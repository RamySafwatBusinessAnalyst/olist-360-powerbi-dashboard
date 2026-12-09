/* ============================================================================
   Olist 360 - Step 01: Create the raw_ tables and load the CSV files
   Database: olist360

   Before running:
   1) Download the dataset from Kaggle:
      https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
   2) Put the 9 CSV files in data/raw/ inside this repository.
   3) Run this script from the repository root with local-infile enabled:
        mysql --local-infile=1 -u <user> -p < sql/01_create_and_load_raw_tables.sql
      (In MySQL Workbench, relative paths depend on the working folder.
       If a file is not found, replace data/raw/ with the full path to
       your data/raw folder.)
   Notes:
   - ESCAPED BY '' : the CSV files use "" for quotes, not backslashes.
     Without it, a backslash inside a review comment breaks the row
     (1-2 reviews were lost before this fix; now all 99,224 load).
   - Empty numeric cells in products are loaded as NULL, not 0.
   ============================================================================ */

CREATE DATABASE IF NOT EXISTS olist360
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE olist360;

-- 1) Customers
CREATE TABLE IF NOT EXISTS raw_customers (
  customer_id               VARCHAR(50),
  customer_unique_id        VARCHAR(50),
  customer_zip_code_prefix  INT,
  customer_city             VARCHAR(100),
  customer_state            VARCHAR(10)
);

-- 2) Geolocation
CREATE TABLE IF NOT EXISTS raw_geolocation (
  geolocation_zip_code_prefix INT,
  geolocation_lat            DECIMAL(10,7),
  geolocation_lng            DECIMAL(10,7),
  geolocation_city           VARCHAR(100),
  geolocation_state          VARCHAR(10)
);

-- 3) Orders
CREATE TABLE IF NOT EXISTS raw_orders (
  order_id                      VARCHAR(50),
  customer_id                   VARCHAR(50),
  order_status                  VARCHAR(30),
  order_purchase_timestamp      VARCHAR(30),
  order_approved_at             VARCHAR(30),
  order_delivered_carrier_date  VARCHAR(30),
  order_delivered_customer_date VARCHAR(30),
  order_estimated_delivery_date VARCHAR(30)
);

-- 4) Order Items
CREATE TABLE IF NOT EXISTS raw_order_items (
  order_id             VARCHAR(50),
  order_item_id        INT,
  product_id           VARCHAR(50),
  seller_id            VARCHAR(50),
  shipping_limit_date  VARCHAR(30),
  price                DECIMAL(12,2),
  freight_value        DECIMAL(12,2)
);

-- 5) Payments
CREATE TABLE IF NOT EXISTS raw_order_payments (
  order_id              VARCHAR(50),
  payment_sequential    INT,
  payment_type          VARCHAR(30),
  payment_installments  INT,
  payment_value         DECIMAL(12,2)
);

-- 6) Reviews
CREATE TABLE IF NOT EXISTS raw_order_reviews (
  review_id               VARCHAR(50),
  order_id                VARCHAR(50),
  review_score            INT,
  review_comment_title    TEXT,
  review_comment_message  TEXT,
  review_creation_date    VARCHAR(30),
  review_answer_timestamp VARCHAR(30)
);

-- 7) Products
CREATE TABLE IF NOT EXISTS raw_products (
  product_id                 VARCHAR(50),
  product_category_name      VARCHAR(80),
  product_name_lenght        INT,
  product_description_lenght INT,
  product_photos_qty         INT,
  product_weight_g           INT,
  product_length_cm          INT,
  product_height_cm          INT,
  product_width_cm           INT
);

-- 8) Sellers
CREATE TABLE IF NOT EXISTS raw_sellers (
  seller_id              VARCHAR(50),
  seller_zip_code_prefix INT,
  seller_city            VARCHAR(100),
  seller_state           VARCHAR(10)
);

-- 9) Category Translation
CREATE TABLE IF NOT EXISTS raw_category_translation (
  product_category_name         VARCHAR(80),
  product_category_name_english VARCHAR(80)
);

-- Optional: uncomment to clear the tables before re-importing from scratch
-- TRUNCATE TABLE raw_customers;
-- TRUNCATE TABLE raw_geolocation;
-- TRUNCATE TABLE raw_order_items;
-- TRUNCATE TABLE raw_order_payments;
-- TRUNCATE TABLE raw_order_reviews;
-- TRUNCATE TABLE raw_orders;
-- TRUNCATE TABLE raw_products;
-- TRUNCATE TABLE raw_sellers;
-- TRUNCATE TABLE raw_category_translation;


-- 1) customers -> raw_customers
LOAD DATA LOCAL INFILE 'data/raw/olist_customers_dataset.csv'
INTO TABLE raw_customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- 2) geolocation -> raw_geolocation
LOAD DATA LOCAL INFILE 'data/raw/olist_geolocation_dataset.csv'
INTO TABLE raw_geolocation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- 3) order_items -> raw_order_items
LOAD DATA LOCAL INFILE 'data/raw/olist_order_items_dataset.csv'
INTO TABLE raw_order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- 4) order_payments -> raw_order_payments
LOAD DATA LOCAL INFILE 'data/raw/olist_order_payments_dataset.csv'
INTO TABLE raw_order_payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- 5) order_reviews -> raw_order_reviews
LOAD DATA LOCAL INFILE 'data/raw/olist_order_reviews_dataset.csv'
INTO TABLE raw_order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- 6) orders -> raw_orders
LOAD DATA LOCAL INFILE 'data/raw/olist_orders_dataset.csv'
INTO TABLE raw_orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- 7) products -> raw_products
LOAD DATA LOCAL INFILE 'data/raw/olist_products_dataset.csv'
INTO TABLE raw_products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_id, product_category_name,
 @name_len, @desc_len, @photos, @weight, @length, @height, @width)
SET
  -- empty cells stay missing (NULL) instead of silently becoming 0
  product_name_lenght        = NULLIF(@name_len, ''),
  product_description_lenght = NULLIF(@desc_len, ''),
  product_photos_qty         = NULLIF(@photos, ''),
  product_weight_g           = NULLIF(@weight, ''),
  product_length_cm          = NULLIF(@length, ''),
  product_height_cm          = NULLIF(@height, ''),
  product_width_cm           = NULLIF(@width, '');


-- 8) sellers -> raw_sellers
LOAD DATA LOCAL INFILE 'data/raw/olist_sellers_dataset.csv'
INTO TABLE raw_sellers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- 9) category translation -> raw_category_translation
LOAD DATA LOCAL INFILE 'data/raw/product_category_name_translation.csv'
INTO TABLE raw_category_translation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
