# Notebooks

Run them in order, from inside this `notebooks/` folder (see [requirements.txt](../requirements.txt)).

| # | Notebook | Input | Output |
|---|---|---|---|
| 1 | [`01_data_quality.ipynb`](01_data_quality.ipynb) | `core_*.csv` and `ref_*.csv` exported from MySQL (after [SQL step 18](../sql/README.md)) into this folder | `clean_exports/` – cleaned tables with data-quality flags |
| 2 | [`02_feature_engineering_eda.ipynb`](02_feature_engineering_eda.ipynb) | `clean_exports/` | `powerbi_exports/` – feature tables and test results for Power BI; `../assets/charts/` – README charts |

**Notebook 1 – data quality:** date conversion, missing values, duplicates, referential integrity,
numeric and date business rules, category consistency. Problems are flagged, not deleted.

**Notebook 2 – features, EDA and hypothesis tests:** order, customer, RFM, cohort and basket features;
EDA by time, geography, category, delivery, customer segment, cohort and basket;
6 hypothesis tests with effect sizes and robustness checks; executive summary.

Both notebooks run top to bottom without errors (last full run: Python 3.12, packages in `requirements.txt`).

## Building the inputs without MySQL

If you only want to run the notebooks, you can skip MySQL. [`00_build_core_tables.py`](00_build_core_tables.py)
applies the same rules as the SQL scripts (ISO dates, review surrogate key, `unknown` category,
missing translations, coordinates rounded like `DECIMAL(10,7)`, rows sorted by primary key):

```bash
# from the repository root, with the 9 Kaggle CSV files in data/raw/
python notebooks/00_build_core_tables.py data/raw notebooks
```

Both notebooks then give the same results as the committed outputs (only one duplicate count in notebook 1
differs by 4 rows, because MySQL and pandas round coordinates slightly differently).

Do not open and re-save the CSV files in Excel: Excel changes the date format and drops the time of day,
which changes the late-delivery and cohort results.

## Exporting the MySQL tables

In MySQL Workbench: right-click each table → *Table Data Export Wizard* → CSV, and save it in this folder
with the table name (for example `core_orders.csv`). Tables: `core_customers`, `core_orders`, `core_order_items`,
`core_payments`, `core_products`, `core_reviews`, `core_sellers`, `ref_category_translation`, `ref_geolocation`.

## Refreshing the Power BI report

The report reads the notebook outputs directly, as plain `.csv` files, from the folder in the **ProjectFolder** parameter.
Set ProjectFolder to this `notebooks\` folder (default `C:\olist-360-powerbi-dashboard\notebooks\`, ending with a backslash), then click **Refresh**.
Nothing has to be copied or renamed.

| Power BI tables | File read |
|---|---|
| `core_*_clean`, `ref_category_translation_clean` | `clean_exports\<table>.csv` (notebook 01) |
| `orders_features`, `customer_features`, `order_items_category_features`, `basket_features`, `cohort_retention`, `strong_basket_rules` | `powerbi_exports\features_metrics\<table>.csv` (notebook 02) |
| `ref_category_translation`, `Geo_Customer`, `Geo_Seller` | `powerbi_exports\raw_clean\ref_category_translation.csv` and `ref_geolocation_zip.csv` (notebook 02) |
