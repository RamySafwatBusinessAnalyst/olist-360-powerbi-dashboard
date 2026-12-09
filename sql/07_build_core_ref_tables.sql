/* ============================================================================
   Olist 360 - Step 07: Build the core_ and ref_ tables from the raw_ tables
   Database: olist360

   What this script does:
   - Keeps the raw_ tables UNTOUCHED (an exact copy of the CSV files),
     so any step can be re-run from the original data.
   - Builds a clean copy of each table with a clear prefix:
       core_    -> core analytical tables
       ref_     -> reference / enrichment tables
       results_ -> data-quality outputs (created in steps 05, 06, 09-13)
   - Converts all date columns from text (VARCHAR) to DATETIME.
     Both formats found in step 06 are supported:
       ISO : YYYY-MM-DD HH:MI:SS
       US  : MM/DD/YYYY H:MI
     Empty or invalid values become NULL.
   - Removes a trailing carriage return (\r) that LOAD DATA can leave in the
     last column of files saved with Windows line endings.

   Safe to re-run: each core_/ref_ table is dropped and rebuilt.
   Note: run it before steps 12, 15 and 18 (keys are added to these tables later).
   ============================================================================ */

USE olist360;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS core_reviews, core_payments, core_order_items, core_orders,
                     core_customers, core_products, core_sellers,
                     ref_geolocation, ref_category_translation;
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- 1) Orders: 5 date columns converted to DATETIME
-- ============================================================
CREATE TABLE core_orders LIKE raw_orders;
ALTER TABLE core_orders MODIFY order_purchase_timestamp DATETIME NULL;
ALTER TABLE core_orders MODIFY order_approved_at DATETIME NULL;
ALTER TABLE core_orders MODIFY order_delivered_carrier_date DATETIME NULL;
ALTER TABLE core_orders MODIFY order_delivered_customer_date DATETIME NULL;
ALTER TABLE core_orders MODIFY order_estimated_delivery_date DATETIME NULL;

INSERT INTO core_orders (order_id, customer_id, order_status, order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date)
SELECT
  order_id,
  customer_id,
  order_status,
  CASE
    WHEN TRIM(TRAILING '\r' FROM order_purchase_timestamp) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_purchase_timestamp), '%Y-%m-%d %H:%i:%s')
    WHEN TRIM(TRAILING '\r' FROM order_purchase_timestamp) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4} [0-9]{1,2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_purchase_timestamp), '%m/%d/%Y %H:%i')
    ELSE NULL
  END AS order_purchase_timestamp,
  CASE
    WHEN TRIM(TRAILING '\r' FROM order_approved_at) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_approved_at), '%Y-%m-%d %H:%i:%s')
    WHEN TRIM(TRAILING '\r' FROM order_approved_at) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4} [0-9]{1,2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_approved_at), '%m/%d/%Y %H:%i')
    ELSE NULL
  END AS order_approved_at,
  CASE
    WHEN TRIM(TRAILING '\r' FROM order_delivered_carrier_date) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_delivered_carrier_date), '%Y-%m-%d %H:%i:%s')
    WHEN TRIM(TRAILING '\r' FROM order_delivered_carrier_date) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4} [0-9]{1,2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_delivered_carrier_date), '%m/%d/%Y %H:%i')
    ELSE NULL
  END AS order_delivered_carrier_date,
  CASE
    WHEN TRIM(TRAILING '\r' FROM order_delivered_customer_date) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_delivered_customer_date), '%Y-%m-%d %H:%i:%s')
    WHEN TRIM(TRAILING '\r' FROM order_delivered_customer_date) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4} [0-9]{1,2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_delivered_customer_date), '%m/%d/%Y %H:%i')
    ELSE NULL
  END AS order_delivered_customer_date,
  CASE
    WHEN TRIM(TRAILING '\r' FROM order_estimated_delivery_date) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_estimated_delivery_date), '%Y-%m-%d %H:%i:%s')
    WHEN TRIM(TRAILING '\r' FROM order_estimated_delivery_date) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4} [0-9]{1,2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM order_estimated_delivery_date), '%m/%d/%Y %H:%i')
    ELSE NULL
  END AS order_estimated_delivery_date
FROM raw_orders;

-- ============================================================
-- 2) Customers
-- ============================================================
CREATE TABLE core_customers LIKE raw_customers;

INSERT INTO core_customers (customer_id, customer_unique_id, customer_zip_code_prefix, customer_city, customer_state)
SELECT
  customer_id,
  customer_unique_id,
  customer_zip_code_prefix,
  customer_city,
  TRIM(TRAILING '\r' FROM customer_state) AS customer_state
FROM raw_customers;

-- ============================================================
-- 3) Order items: shipping_limit_date converted to DATETIME
-- ============================================================
CREATE TABLE core_order_items LIKE raw_order_items;
ALTER TABLE core_order_items MODIFY shipping_limit_date DATETIME NULL;

INSERT INTO core_order_items (order_id, order_item_id, product_id, seller_id, shipping_limit_date, price, freight_value)
SELECT
  order_id,
  order_item_id,
  product_id,
  seller_id,
  CASE
    WHEN TRIM(TRAILING '\r' FROM shipping_limit_date) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM shipping_limit_date), '%Y-%m-%d %H:%i:%s')
    WHEN TRIM(TRAILING '\r' FROM shipping_limit_date) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4} [0-9]{1,2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM shipping_limit_date), '%m/%d/%Y %H:%i')
    ELSE NULL
  END AS shipping_limit_date,
  price,
  freight_value
FROM raw_order_items;

-- ============================================================
-- 4) Payments
-- ============================================================
CREATE TABLE core_payments LIKE raw_order_payments;

INSERT INTO core_payments (order_id, payment_sequential, payment_type, payment_installments, payment_value)
SELECT
  order_id,
  payment_sequential,
  payment_type,
  payment_installments,
  payment_value
FROM raw_order_payments;

-- ============================================================
-- 5) Reviews: 2 date columns converted to DATETIME
-- ============================================================
CREATE TABLE core_reviews LIKE raw_order_reviews;
ALTER TABLE core_reviews MODIFY review_creation_date DATETIME NULL;
ALTER TABLE core_reviews MODIFY review_answer_timestamp DATETIME NULL;

INSERT INTO core_reviews (review_id, order_id, review_score, review_comment_title, review_comment_message, review_creation_date, review_answer_timestamp)
SELECT
  review_id,
  order_id,
  review_score,
  review_comment_title,
  review_comment_message,
  CASE
    WHEN TRIM(TRAILING '\r' FROM review_creation_date) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM review_creation_date), '%Y-%m-%d %H:%i:%s')
    WHEN TRIM(TRAILING '\r' FROM review_creation_date) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4} [0-9]{1,2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM review_creation_date), '%m/%d/%Y %H:%i')
    ELSE NULL
  END AS review_creation_date,
  CASE
    WHEN TRIM(TRAILING '\r' FROM review_answer_timestamp) REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM review_answer_timestamp), '%Y-%m-%d %H:%i:%s')
    WHEN TRIM(TRAILING '\r' FROM review_answer_timestamp) REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4} [0-9]{1,2}:[0-9]{2}$'
      THEN STR_TO_DATE(TRIM(TRAILING '\r' FROM review_answer_timestamp), '%m/%d/%Y %H:%i')
    ELSE NULL
  END AS review_answer_timestamp
FROM raw_order_reviews;

-- ============================================================
-- 6) Products
-- ============================================================
CREATE TABLE core_products LIKE raw_products;

INSERT INTO core_products (product_id, product_category_name, product_name_lenght, product_description_lenght, product_photos_qty, product_weight_g, product_length_cm, product_height_cm, product_width_cm)
SELECT
  product_id,
  product_category_name,
  product_name_lenght,
  product_description_lenght,
  product_photos_qty,
  product_weight_g,
  product_length_cm,
  product_height_cm,
  product_width_cm
FROM raw_products;

-- ============================================================
-- 7) Sellers
-- ============================================================
CREATE TABLE core_sellers LIKE raw_sellers;

INSERT INTO core_sellers (seller_id, seller_zip_code_prefix, seller_city, seller_state)
SELECT
  seller_id,
  seller_zip_code_prefix,
  seller_city,
  TRIM(TRAILING '\r' FROM seller_state) AS seller_state
FROM raw_sellers;

-- ============================================================
-- 8) Geolocation (reference)
-- ============================================================
CREATE TABLE ref_geolocation LIKE raw_geolocation;

INSERT INTO ref_geolocation (geolocation_zip_code_prefix, geolocation_lat, geolocation_lng, geolocation_city, geolocation_state)
SELECT
  geolocation_zip_code_prefix,
  geolocation_lat,
  geolocation_lng,
  geolocation_city,
  TRIM(TRAILING '\r' FROM geolocation_state) AS geolocation_state
FROM raw_geolocation;

-- ============================================================
-- 9) Category translation (reference)
-- ============================================================
CREATE TABLE ref_category_translation LIKE raw_category_translation;

INSERT INTO ref_category_translation (product_category_name, product_category_name_english)
SELECT
  product_category_name,
  TRIM(TRAILING '\r' FROM product_category_name_english) AS product_category_name_english
FROM raw_category_translation;

-- ============================================================
-- 10) Validation: row counts must match raw, and no date may be lost
-- ============================================================
SELECT 'orders'      AS tbl, (SELECT COUNT(*) FROM raw_orders)         AS raw_rows, (SELECT COUNT(*) FROM core_orders)         AS core_rows
UNION ALL SELECT 'customers',   (SELECT COUNT(*) FROM raw_customers),      (SELECT COUNT(*) FROM core_customers)
UNION ALL SELECT 'order_items', (SELECT COUNT(*) FROM raw_order_items),    (SELECT COUNT(*) FROM core_order_items)
UNION ALL SELECT 'payments',    (SELECT COUNT(*) FROM raw_order_payments), (SELECT COUNT(*) FROM core_payments)
UNION ALL SELECT 'reviews',     (SELECT COUNT(*) FROM raw_order_reviews),  (SELECT COUNT(*) FROM core_reviews)
UNION ALL SELECT 'products',    (SELECT COUNT(*) FROM raw_products),       (SELECT COUNT(*) FROM core_products)
UNION ALL SELECT 'sellers',     (SELECT COUNT(*) FROM raw_sellers),        (SELECT COUNT(*) FROM core_sellers)
UNION ALL SELECT 'geolocation', (SELECT COUNT(*) FROM raw_geolocation),    (SELECT COUNT(*) FROM ref_geolocation)
UNION ALL SELECT 'category_translation', (SELECT COUNT(*) FROM raw_category_translation), (SELECT COUNT(*) FROM ref_category_translation);

-- Dates that had a value in raw_ but could not be converted (expected: 0 everywhere)
SELECT 'order_purchase_timestamp' AS column_name, COUNT(*) AS failed_conversions
FROM raw_orders r JOIN core_orders c ON c.order_id = r.order_id
WHERE TRIM(TRAILING '\r' FROM r.order_purchase_timestamp) <> '' AND c.order_purchase_timestamp IS NULL
UNION ALL
SELECT 'order_delivered_customer_date', COUNT(*)
FROM raw_orders r JOIN core_orders c ON c.order_id = r.order_id
WHERE TRIM(TRAILING '\r' FROM r.order_delivered_customer_date) <> '' AND c.order_delivered_customer_date IS NULL
UNION ALL
SELECT 'order_estimated_delivery_date', COUNT(*)
FROM raw_orders r JOIN core_orders c ON c.order_id = r.order_id
WHERE TRIM(TRAILING '\r' FROM r.order_estimated_delivery_date) <> '' AND c.order_estimated_delivery_date IS NULL;

SHOW TABLES FROM olist360;
