# Olist 360: Sales, Retention, Delivery & Customer Intelligence Dashboard

An end-to-end **Business Analyst / Business Intelligence project** built using **SQL, Python, and Power BI** on the **Olist Brazilian E-Commerce Public Dataset**.

This project was designed to provide a unified analytical view of marketplace performance across **sales trends, customer retention, delivery operations, product/category performance, customer satisfaction, and basket cross-sell opportunities**.

---

## Project Overview

Olist 360 is a business intelligence and customer analytics project created to help business users move from fragmented operational reporting to a more strategic understanding of:

- what drives revenue
- where operational gaps exist
- which customers and categories create the most value
- which business levers can improve long-term performance

The project combines:

- data cleaning and validation
- analytical feature engineering
- exploratory data analysis (EDA)
- Power BI dashboard design

into one decision-support framework.

---

## Business Problem

The business lacks a unified analytical view connecting:

- sales performance
- customer loyalty
- delivery operations
- customer satisfaction

Without this integration, it becomes difficult to identify the true drivers of growth, detect operational bottlenecks, and understand retention behavior.

---

## Project Objectives

This project was built to answer the following business questions:

1. How have revenue and order volume changed over time?
2. Which geographies drive revenue growth?
3. Which categories generate the highest revenue and which underperform?
4. How do delivery delays affect customer satisfaction?
5. Which customer segments are the most valuable?
6. How strong is customer retention over time?
7. Which basket and cross-sell opportunities can increase value per order?

---

## Tools & Technologies

- **SQL (MySQL 8)** → 18 tested scripts: loading, data-quality checks, primary/foreign keys, relational model
- **Python (pandas, SciPy, statsmodels)** → cleaning, feature engineering, EDA, hypothesis tests
- **Power BI** → data model, DAX KPIs, 8 dashboard pages
- **Jupyter Notebook** → documented, reproducible analysis (runs top to bottom)

---

## Analytical Scope

The project covers the following analytical themes:

- **Sales & Trends**
- **Geography Performance**
- **Category Performance**
- **Delivery & Customer Satisfaction**
- **Customer Segmentation (RFM)**
- **Cohort Retention**
- **Basket & Cross-Sell Analysis**

---

## Key Insights

Each insight follows the pattern **number → what it means → action**.

| # | Number | What it means | Action |
|---|--------|---------------|--------|
| 1 | Jan–Aug 2018 revenue **+137%** vs 2017, orders **+135%**; monthly AOV stayed between **R$147–174**. Peak month: **Nov 2017** (R$1.19M). | Growth came from more orders, not bigger orders. | Plan capacity for Q4 peaks; use basket tactics (insight 6) to lift AOV. |
| 2 | **SP = 37.5%** of revenue; top 3 states (SP, RJ, MG) = **62.6%**; top 10 = **87.4%**. | Revenue depends heavily on the South-East. | Protect service levels in SP/RJ/MG first; test growth in the next 5 states. |
| 3 | Top 10 categories = **62.4%** of item sales; top 3 (health & beauty, watches & gifts, bed/bath/table) = **25.8%**. | A small set of categories drives the business. | Focus stock, seller and marketing effort on these categories. |
| 4 | **6.8%** of delivered orders arrive late. Late orders score **2.27★ vs 4.21★** on time; the gap stays **−1.93★** after controlling for state, category, freight and basket size, and holds in **26 of 27 states**. Worst states: **AL 21.4%**, **MA 17.4%**, **SE 15.2%** late. | Late delivery is the biggest driver of bad reviews. Delays of more than 3 days average **1.86★**. | Fix delivery in the worst states first (see recommendation 1). |
| 5 | Only **3.1%** of 96,096 customers buy again, and they bring **5.9%** of revenue. Cohort retention averages **0.5%** in month 1. A **late first delivery** lowers the repeat rate from **4.23% to 3.32%** (−21%). | The business runs on new customers; a bad first delivery makes them even less likely to return. | Build a second-order programme and protect the first delivery (see recommendation 2). |
| 6 | Orders with 2+ categories have a higher median value (R$207 vs R$105), but mostly because they have more items: per item they are **not** more valuable (R$86 vs R$96). Only **0.8%** of orders mix categories. | Cross-sell works by adding items, not premium items. The upside is real but modest. | Test "frequently bought together" bundles (see recommendation 3). |

<table>
<tr>
<td><img src="assets/charts/01_revenue_trend.png" alt="Monthly revenue trend" width="100%"></td>
<td><img src="assets/charts/02_revenue_by_state.png" alt="Revenue share by state" width="100%"></td>
</tr>
<tr>
<td><img src="assets/charts/03_top_categories.png" alt="Top 10 categories by item sales" width="100%"></td>
<td><img src="assets/charts/04_review_by_delivery_delay.png" alt="Review score by delivery delay" width="100%"></td>
</tr>
<tr>
<td><img src="assets/charts/05_repeat_rate_first_delivery.png" alt="Repeat rate after on-time vs late first delivery" width="100%"></td>
<td><img src="assets/charts/06_cross_sell_value.png" alt="Order value and value per item, single vs multi-category" width="100%"></td>
</tr>
</table>

> Method: hypothesis tests (Mann–Whitney U, chi-square) plus a regression robustness check in [`notebooks/02_feature_engineering_eda.ipynb`](notebooks/02_feature_engineering_eda.ipynb). Results show strong associations, not proven cause and effect.

## Top 3 Recommendations

| # | Recommendation | Estimated impact | Owner | KPI to track |
|---|----------------|------------------|-------|--------------|
| 1 | **Fix late deliveries**, starting with AL, MA, SE and other North-East states (carrier review, realistic delivery dates, seller dispatch SLAs). | Cutting the late rate from 6.8% to 4% means ≈ **2,700 fewer late orders** over the data period and ≈ **+0.05★** on the average review. | Logistics / Operations | Late-delivery rate by state; average review score |
| 2 | **Win the second order**: a post-delivery voucher and follow-up in the first 30–90 days, with extra care for customers whose first order arrived late. | Raising the repeat rate from 3.1% to 4.0% gives ≈ **865 extra repeat customers**, ≈ **R$139K** (+0.9% revenue) at the average order value of R$161. | CRM / Marketing | 90-day repeat rate; M1–M3 cohort retention |
| 3 | **Add "frequently bought together" bundles** using the association rules. | Lifting multi-category orders from 0.8% to 2–3% ≈ **R$94K–171K** (+0.6–1.1% revenue). | Category / E-commerce Product | Share of multi-category orders; items per order |

*Estimates are simple, order-of-magnitude scenarios based on the 2016–2018 data, not forecasts.*

---

## Dashboard Pages

The Power BI solution includes the following dashboard pages:

- **Executive Overview**
- **Sales & Trends**
- **Geography**
- **Category Performance**
- **Delivery & Satisfaction**
- **Customers / RFM**
- **Cohort Retention**
- **Basket & Cross-Sell**

---

## Project Workflow

| Step | Tool | What happens | Where |
|---|---|---|---|
| 1 | MySQL | Load the 9 CSV files, check data quality, build `core_`/`ref_` tables with real dates, add primary and foreign keys | [`sql/`](sql/README.md) (18 scripts, run in order) |
| 2 | Python | Clean the tables and flag data-quality issues | [`notebooks/01_data_quality.ipynb`](notebooks/01_data_quality.ipynb) |
| 3 | Python | Build features, run EDA and 6 hypothesis tests, export tables for Power BI | [`notebooks/02_feature_engineering_eda.ipynb`](notebooks/02_feature_engineering_eda.ipynb) |
| 4 | Power BI | Data model, DAX measures and 8 dashboard pages | [`powerbi/Olis_360.pbip`](powerbi/) |
| 5 | Report | Findings and recommendations | [`report/project-report.pdf`](report/project-report.pdf) |

---

## Dashboard Preview

![Executive Overview](dashboards/screenshots/executive-overview.png)

### Sales & Trends
![Sales & Trends](dashboards/screenshots/sales-trends.png)

### Delivery & Satisfaction
![Delivery & Satisfaction](dashboards/screenshots/delivery.png)

### Customers / RFM
![Customers / RFM](dashboards/screenshots/customers-rfm.png)

For additional visuals, see the full screenshots inside the **dashboards/screenshots/** folder.

---

## Business Value

This project demonstrates how a Business Analyst can move from raw transactional data to:

- executive KPI design
- structured analytical modeling
- business-focused dashboards
- strategic recommendations

The project highlights three major business opportunities:

- improving delivery reliability (the biggest driver of low reviews)
- strengthening customer retention (winning the second order)
- modest basket growth through bundles and cross-sell

---

## How to Reproduce

1. **Get the data:** download the 9 CSV files from Kaggle into `data/raw/` ([instructions](data/README.md)).
2. **SQL:** run `sql/01_…` to `sql/18_…` in order in MySQL 8 ([run order](sql/README.md)), then export the `core_` and `ref_` tables to CSV into `notebooks/`.
3. **Python:** install Python 3.12 and the packages:
   ```bash
   pip install -r requirements.txt
   ```
   Then run `notebooks/01_data_quality.ipynb` and `notebooks/02_feature_engineering_eda.ipynb` from top to bottom ([details](notebooks/README.md)).
4. **Power BI:** open `powerbi/Olis_360.pbip` in Power BI Desktop, set the **ProjectFolder** parameter to your data folder, and click **Refresh**.

---

## Data Source & License

- **Dataset:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle) – about 100k anonymized orders from 2016–2018.
- **Data license:** CC BY-NC-SA 4.0, owned by Olist. The data is not redistributed in this repository; see [DATA_NOTICE.md](DATA_NOTICE.md) and [data/README.md](data/README.md).
- **Code & documentation:** [MIT License](LICENSE).

This is an independent portfolio project, not affiliated with or endorsed by Olist.

---

## Repository Structure

```text
sql/                     -> 18 MySQL scripts, run in order (load, quality checks, keys, data model)
notebooks/               -> 01 data quality, 02 feature engineering + EDA + hypothesis tests
powerbi/                 -> Power BI project (Olis_360.pbip: report + semantic model)
dashboards/screenshots/  -> Power BI dashboard screenshots
assets/charts/           -> README charts (built by notebook 02)
report/                  -> final project report (PDF)
data/                    -> how to download the dataset (data is not stored here)
requirements.txt         -> Python packages
```

---

## Author

**Ramy Safwat** – Business Analyst
