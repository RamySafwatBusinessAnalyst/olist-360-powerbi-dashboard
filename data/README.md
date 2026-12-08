# Data

The dataset files are **not stored in this repository**. They are licensed by Olist under CC BY-NC-SA 4.0 (see [DATA_LICENSE.md](../DATA_LICENSE.md)).

## How to get the data

1. Download the **Brazilian E-Commerce Public Dataset by Olist** from Kaggle:
   https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
2. Unzip it and place the 9 CSV files in `data/raw/`:

```text
data/raw/
├── olist_customers_dataset.csv
├── olist_geolocation_dataset.csv
├── olist_order_items_dataset.csv
├── olist_order_payments_dataset.csv
├── olist_order_reviews_dataset.csv
├── olist_orders_dataset.csv
├── olist_products_dataset.csv
├── olist_sellers_dataset.csv
└── product_category_name_translation.csv
```

`data/raw/` is listed in `.gitignore`, so these files are never committed.

## Tables used in the project

Customers, orders, order items, payments, products, reviews, sellers, category translation and ZIP-level geolocation.
The cleaned versions are produced by the notebooks in `notebooks/`.
