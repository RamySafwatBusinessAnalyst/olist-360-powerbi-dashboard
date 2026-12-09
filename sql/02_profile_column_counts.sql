/* Olist 360 - Step 02: Count the columns in each raw_ table (expected: 9 tables) */

USE olist360;

SELECT
    table_name,
    COUNT(*) AS column_count
FROM information_schema.columns
WHERE table_schema = 'olist360'
GROUP BY table_name
ORDER BY table_name;
