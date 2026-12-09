# SQL – Data Loading, Quality Checks and Data Model (MySQL)

These scripts load the 9 Olist CSV files into MySQL, check data quality, and build a clean
relational model with primary and foreign keys. Run them **in number order**.

**Requirements:** MySQL 8 (or MariaDB 10.6+), with `local_infile` enabled for step 01.
All 18 scripts were tested end to end on the full dataset in strict SQL mode, with no errors or warnings.

## Layers

| Prefix | Meaning | Created in |
|---|---|---|
| `raw_` | Exact copy of the CSV files, never changed | 01 |
| `core_` | Cleaned analytical tables (dates as `DATETIME`, keys added) | 07 |
| `ref_` | Reference tables (category translation, geolocation) | 07 |
| `results_` | Data-quality logs (one `run_id` per execution) | 05, 06, 09–13 |

## Run order

| # | Script | What it does | Changes data? |
|---|---|---|---|
| 01 | `01_create_and_load_raw_tables.sql` | Creates the `olist360` database and the 9 `raw_` tables, loads the CSV files | Yes |
| 02 | `02_profile_column_counts.sql` | Counts the columns in each table | No |
| 03 | `03_profile_row_counts.sql` | Counts the rows in each table (compare with the CSV files) | No |
| 04 | `04_data_quality_checks.sql` | Missing values and duplicate checks on the raw tables | No |
| 05 | `05_log_data_quality_results.sql` | Saves the checks from 04 in `results_dq_runs` / `results_dq_results` | Logs only |
| 06 | `06_validate_raw_data_types.sql` | Checks the date and number formats in the raw tables | Logs only |
| 07 | `07_build_core_ref_tables.sql` | Builds `core_` / `ref_` tables from `raw_`, converts dates to `DATETIME` | Yes |
| 08 | `08_check_model_prerequisites.sql` | Storage engine, column inventory and key columns | No |
| 09 | `09_validate_fk_plan.sql` | Checks that each planned foreign key has matching data types | Logs only |
| 10 | `10_log_primary_key_status.sql` | Records which tables already have a primary key | Logs only |
| 11 | `11_check_primary_key_candidates.sql` | Checks candidate keys for NULLs and duplicates | Logs only |
| 12 | `12_add_reviews_surrogate_key.sql` | Adds a surrogate key to `core_reviews` (`review_id` is not unique) | Yes |
| 13 | `13_check_orphan_records.sql` | Adds indexes and checks for orphan records | Logs only |
| 14 | `14_list_primary_keys.sql` | Lists primary keys per table | No |
| 15 | `15_add_primary_keys.sql` | Adds the remaining primary keys (single and composite) | Yes |
| 16 | `16_fix_missing_categories.sql` | Replaces empty product categories with `unknown` | Yes |
| 17 | `17_fix_orphan_categories.sql` | Adds 2 categories missing from the translation table | Yes |
| 18 | `18_build_foreign_keys.sql` | Creates the 7 foreign keys of the data model | Yes |

## How to run

From the repository root, after placing the CSV files in `data/raw/` (see [data/README.md](../data/README.md)):

```bash
mysql --local-infile=1 -u <user> -p < sql/01_create_and_load_raw_tables.sql
```

Then run 02 → 18 the same way, or open them one by one in MySQL Workbench.
Step 07 drops and rebuilds the `core_`/`ref_` tables, so to start over, run again from step 07.

## Data model (after step 18)

```text
core_customers 1 ──< core_orders 1 ──< core_order_items >── 1 core_products >── 1 ref_category_translation
                          │                      └──────────── >── 1 core_sellers
                          ├──< core_payments
                          └──< core_reviews
```

## Key findings from the checks

- All 9 files load fully (99,441 orders; 99,224 reviews; 1,000,163 geolocation rows).
- `review_id` is not unique, so `core_reviews` uses a surrogate key.
- 610 products have no category; they are set to `unknown` (step 16).
- 2 categories had no English translation; they are added in step 17.
- No orphan payments; all 7 foreign keys are created without errors.

## Next step

The `core_` and `ref_` tables are exported to CSV and cleaned further in
[`notebooks/01_data_quality.ipynb`](../notebooks/01_data_quality.ipynb).
