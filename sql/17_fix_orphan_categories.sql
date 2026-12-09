/* ============================================================
   Olist 360 - Step 17: Add missing categories to the translation table
   Schema: olist360

   PURPOSE:
   --------
   - Two product categories exist in core_products but not in
     ref_category_translation (orphans found by the query below).
   - Add them with an English translation so the foreign key
     core_products -> ref_category_translation (step 18) succeeds.
   - Safe to re-run: a category is only added if it is not there yet.
   ============================================================ */

USE olist360;

-- 1) Find categories in products that have no translation
SELECT DISTINCT p.product_category_name
FROM core_products p
LEFT JOIN ref_category_translation t
  ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND t.product_category_name IS NULL;

-- 2) Add the missing categories with an English name
INSERT INTO ref_category_translation (product_category_name, product_category_name_english)
SELECT v.product_category_name, v.product_category_name_english
FROM (
  SELECT 'pc_gamer' AS product_category_name,
         'PC gamer' AS product_category_name_english
  UNION ALL
  SELECT 'portateis_cozinha_e_preparadores_de_alimentos',
         'Portable kitchen and food preparation appliances'
) v
WHERE NOT EXISTS (
  SELECT 1 FROM ref_category_translation t
  WHERE t.product_category_name = v.product_category_name
);

-- 3) Check: this should now return no rows
SELECT DISTINCT p.product_category_name
FROM core_products p
LEFT JOIN ref_category_translation t
  ON p.product_category_name = t.product_category_name
WHERE t.product_category_name IS NULL;
