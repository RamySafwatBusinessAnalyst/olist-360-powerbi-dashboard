"""Build the notebook inputs (core_*.csv and ref_*.csv) straight from the Kaggle files.

Use this when you do not want to run the MySQL steps. It applies the same rules as
the SQL scripts, so notebook 01 gets the same inputs:

- sql/07: copy each raw table to a core_/ref_ table (dates stay in ISO format).
- sql/12: add the surrogate key review_row_id to core_reviews (review_id is not unique).
- sql/16: replace missing product categories with "unknown" and add "unknown"
  to the translation table.
- sql/17: add the two categories that are missing from the translation table.
- sql/01: latitude and longitude are stored as DECIMAL(10,7), so they are rounded to 7 decimals.
- sql/15: rows are sorted by primary key, the order MySQL returns them in.

Usage (from the repository root):
    python notebooks/00_build_core_tables.py data/raw notebooks
"""

import sys
from pathlib import Path

import pandas as pd

RAW_FILES = {
    "core_customers": "olist_customers_dataset.csv",
    "core_orders": "olist_orders_dataset.csv",
    "core_order_items": "olist_order_items_dataset.csv",
    "core_payments": "olist_order_payments_dataset.csv",
    "core_products": "olist_products_dataset.csv",
    "core_reviews": "olist_order_reviews_dataset.csv",
    "core_sellers": "olist_sellers_dataset.csv",
    "ref_category_translation": "product_category_name_translation.csv",
    "ref_geolocation": "olist_geolocation_dataset.csv",
}

PRIMARY_KEYS = {
    "core_customers": ["customer_id"],
    "core_orders": ["order_id"],
    "core_order_items": ["order_id", "order_item_id"],
    "core_payments": ["order_id", "payment_sequential"],
    "core_products": ["product_id"],
    "core_reviews": ["review_row_id"],
    "core_sellers": ["seller_id"],
    "ref_category_translation": ["product_category_name"],
}

MISSING_TRANSLATIONS = [
    ("pc_gamer", "PC gamer"),
    ("portateis_cozinha_e_preparadores_de_alimentos", "Portable kitchen and food preparation appliances"),
]


def main(raw_dir: Path, out_dir: Path) -> None:
    tables = {name: pd.read_csv(raw_dir / file, dtype=str, keep_default_na=False) for name, file in RAW_FILES.items()}

    # sql/01: DECIMAL(10,7) for coordinates.
    geo = tables["ref_geolocation"]
    for col in ["geolocation_lat", "geolocation_lng"]:
        geo[col] = pd.to_numeric(geo[col]).round(7)

    # sql/12: surrogate key for reviews, in file order.
    reviews = tables["core_reviews"]
    reviews["review_row_id"] = range(1, len(reviews) + 1)

    # sql/16: one controlled value for missing categories.
    products = tables["core_products"]
    products.loc[products["product_category_name"].str.strip() == "", "product_category_name"] = "unknown"

    # sql/16 + sql/17: complete the translation table.
    translation = tables["ref_category_translation"]
    extra = [("unknown", "")] + MISSING_TRANSLATIONS
    known = set(translation["product_category_name"])
    rows = [r for r in extra if r[0] not in known]
    tables["ref_category_translation"] = pd.concat(
        [translation, pd.DataFrame(rows, columns=translation.columns)], ignore_index=True
    )

    # sql/15: sort by primary key so row order (and tie-breaking in pandas) matches MySQL.
    for name, keys in PRIMARY_KEYS.items():
        df = tables[name]
        num = [k for k in keys if k in ("order_item_id", "payment_sequential", "review_row_id")]
        for k in num:
            df[k] = df[k].astype(int)
        tables[name] = df.sort_values(keys, kind="mergesort").reset_index(drop=True)

    out_dir.mkdir(parents=True, exist_ok=True)
    for name, df in tables.items():
        df.to_csv(out_dir / f"{name}.csv", index=False, encoding="utf-8")
        print(f"{name:26s} {len(df):>9,} rows")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("Usage: python notebooks/00_build_core_tables.py <raw_dir> <out_dir>")
    main(Path(sys.argv[1]), Path(sys.argv[2]))
