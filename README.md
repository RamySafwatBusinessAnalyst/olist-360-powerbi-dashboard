# Olist 360 – E-Commerce Sales, Delivery & Retention Analysis

**An end-to-end Business Analyst project: MySQL → Python → Power BI** on ~100,000 real orders from Olist, a Brazilian e-commerce marketplace platform.
It finds what drives revenue, why customers leave unhappy, and what to fix first – with numbers, statistical tests and a recommended action for each finding.

![MySQL](https://img.shields.io/badge/MySQL-8-4479A1?logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebooks-F37626?logo=jupyter&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)
[![Executive summary](https://img.shields.io/badge/Executive%20summary-PDF-6A3FD6)](report/executive-summary.pdf)
[![Slides](https://img.shields.io/badge/Slides-10%20pages-6A3FD6)](report/olist-360-deck.pdf)

| 99,441 orders | 96,096 customers | R$ 15.7M revenue (GMV) | 18 SQL scripts | 6 hypothesis tests | 8 dashboard pages |
|:---:|:---:|:---:|:---:|:---:|:---:|

![Executive Overview dashboard](dashboards/screenshots/executive-overview.png)

**Short on time?** Read the [2-page executive summary (PDF)](report/executive-summary.pdf) or flip through the [10-slide deck](report/olist-360-deck.pdf).

**Contents:** [Key Results](#key-results) · [Business Problem](#business-problem) · [How It Works](#how-it-works) · [Key Insights](#key-insights) · [Recommendations](#top-3-recommendations) · [Dashboard](#dashboard) · [Skills](#skills-demonstrated) · [Limitations](#limitations-and-next-steps) · [Reproduce](#how-to-reproduce) · [Structure](#repository-structure) · [Data & License](#data-source--license) · [Author](#about-the-author)

---

## Key Results

- **Late delivery is the biggest problem:** late orders score **2.27★ vs 4.21★**, a gap that holds after controlling for state, category, freight and basket size – and a late *first* order means **~21% fewer repeat buyers**.
- **The business runs on new customers:** only **3.1%** of customers buy again; month-1 retention is **0.5%**.
- **Revenue is concentrated:** SP, RJ and MG bring **63%** of revenue; the top 10 categories bring **62%** of item sales.
- **Top recommendation:** cut late deliveries in the worst states (AL, MA, SE) – about **2,670 fewer late orders** and better reviews.

---

## Business Problem

Olist's data was spread across orders, payments, reviews, products and customers, with no single view linking **sales, delivery, satisfaction and loyalty**.
This project answers seven business questions:

1. How have revenue and orders changed over time?
2. Which states drive revenue?
3. Which categories perform best and worst?
4. How do delivery delays affect customer satisfaction?
5. Which customer segments are most valuable (RFM)?
6. How strong is retention over time (cohorts)?
7. Which cross-sell opportunities can raise order value?

---

## How It Works

```mermaid
flowchart LR
    A["Kaggle<br/>9 CSV files"] --> B[("MySQL 8<br/>raw → core / ref tables<br/>quality checks, keys<br/>18 SQL scripts")]
    B --> C["Python – notebook 01<br/>data quality<br/>(flags, not deletes)"]
    C --> D["Python – notebook 02<br/>features, EDA,<br/>6 hypothesis tests"]
    D --> E["Power BI<br/>data model, 50 DAX measures,<br/>8 dashboard pages"]
    D --> F["Insights &<br/>recommendations"]
    E --> F
```

<details>
<summary><b>What happens in each step</b></summary>

| Step | What happens | Where |
|---|---|---|
| 1. SQL | Load the CSV files, check data quality, build clean tables with real dates, add primary and foreign keys | [`sql/`](sql/README.md) |
| 2. Data quality | Check dates, missing values, duplicates, links between tables and business rules; flag problems | [`01_data_quality.ipynb`](notebooks/01_data_quality.ipynb) |
| 3. Analysis | Order, customer, RFM, cohort and basket features; EDA; 6 hypothesis tests with effect sizes and robustness checks | [`02_feature_engineering_eda.ipynb`](notebooks/02_feature_engineering_eda.ipynb) |
| 4. Dashboard | Data model, 50 DAX measures ([list](powerbi/measures.md)), 8 interactive pages | [`powerbi/`](powerbi/) |
| 5. Report | 2-page executive summary and full write-up of findings | [`report/`](report/) |

</details>

---

## Key Insights

Each insight follows the pattern **number → what it means → action**. Every KPI is defined once in [docs/kpi_definitions.md](docs/kpi_definitions.md) (for example, late rate = late ÷ delivered orders).

| # | Number | What it means | Action |
|---|--------|---------------|--------|
| 1 | Jan–Aug 2018 revenue **+137%** vs 2017, orders **+135%**; monthly AOV stayed between **R$147–174**. Peak month: **Nov 2017** (R$1.19M). | Growth came from more orders, not bigger orders. | Plan capacity for Q4 peaks; use basket tactics (insight 6) to lift AOV. |
| 2 | **SP = 37.5%** of revenue; top 3 states (SP, RJ, MG) = **62.6%**; top 10 = **87.4%**. | Revenue depends heavily on the South-East. | Protect service levels in SP/RJ/MG first; test growth in the next 5 states. |
| 3 | Top 10 categories = **62.4%** of item sales; top 3 (health & beauty, watches & gifts, bed/bath/table) = **25.8%**. | A small set of categories drives the business. | Focus stock, seller and marketing effort on these categories. |
| 4 | **6.8%** of delivered orders arrive late. Late orders score **2.27★ vs 4.21★** on time; the gap stays **−1.93★** (95% CI −1.97 to −1.89) after controlling for state, category, freight and basket size, and holds in **26 of 27 states**. Worst states: **AL 21.4%**, **MA 17.4%**, **SE 15.2%** late. | Late delivery is the biggest driver of bad reviews. Delays of more than 3 days average **1.86★**. | Fix delivery in the worst states first (see recommendation 1). |
| 5 | Only **3.1%** of 96,096 customers buy again, and they bring **5.9%** of revenue. Cohort retention is **0.5%** in month 1 (fully observed cohorts only). A **late first delivery** lowers the repeat rate from **4.23% to 3.32%** (−21%; gap −0.91 pp, 95% CI −1.49 to −0.30). | The business runs on new customers; a bad first delivery makes them even less likely to return. | Build a second-order programme and protect the first delivery (see recommendation 2). |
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

> Method: hypothesis tests (Mann–Whitney U, Kruskal–Wallis, chi-square) with effect sizes, plus a regression robustness check, in [`02_feature_engineering_eda.ipynb`](notebooks/02_feature_engineering_eda.ipynb). Results show strong associations, not proven cause and effect.

---

## Top 3 Recommendations

| # | Recommendation | Estimated impact | Owner | KPI to track |
|---|----------------|------------------|-------|--------------|
| 1 | **Fix late deliveries**, starting with AL, MA, SE and other North-East states (carrier review, realistic delivery dates, seller dispatch SLAs). | Cutting the late rate (late ÷ delivered orders) from 6.8% to 4% means ≈ **2,670 fewer late orders** over the data period and ≈ **+0.05★** on the average review. | Logistics / Operations | Late-delivery rate by state; average review score |
| 2 | **Win the second order**: a post-delivery voucher and follow-up in the first 30–90 days, with extra care for customers whose first order arrived late. | Raising the repeat rate from 3.1% to 4.0% gives ≈ **865 extra repeat customers**, ≈ **R$139K** (+0.9% revenue) at the average order value of R$160. | CRM / Marketing | 90-day repeat rate; M1–M3 cohort retention |
| 3 | **Add "frequently bought together" bundles** using the association rules. | Lifting multi-category orders from 0.8% to 2–3% ≈ **R$94K–171K** (+0.6–1.1% revenue). | Category / E-commerce Product | Share of multi-category orders; items per order |

*Estimates are simple, order-of-magnitude scenarios based on the 2016–2018 data, not forecasts. Assumptions and low / high ranges: [docs/kpi_definitions.md](docs/kpi_definitions.md#impact-estimates-assumptions-and-ranges).*

---

## Dashboard

Built in Power BI with page navigation, slicers (period, state, category, segment), month/quarter/year comparisons and drill-downs. All 8 pages are also in one [PDF export](dashboards/olist-360-dashboard.pdf).

<details>
<summary><b>Show all 8 dashboard pages</b></summary>

| | |
|---|---|
| **Executive Overview**<br/><img src="dashboards/screenshots/executive-overview.png" alt="Executive Overview" width="100%"> | **Sales & Trends**<br/><img src="dashboards/screenshots/sales-trends.png" alt="Sales & Trends" width="100%"> |
| **Geography**<br/><img src="dashboards/screenshots/geography.png" alt="Geography" width="100%"> | **Category**<br/><img src="dashboards/screenshots/category.png" alt="Category" width="100%"> |
| **Delivery & Satisfaction**<br/><img src="dashboards/screenshots/delivery.png" alt="Delivery & Satisfaction" width="100%"> | **Customers / RFM**<br/><img src="dashboards/screenshots/customers-rfm.png" alt="Customers / RFM" width="100%"> |
| **Cohort Retention**<br/><img src="dashboards/screenshots/cohort-retention.png" alt="Cohort Retention" width="100%"> | **Basket & Cross-Sell**<br/><img src="dashboards/screenshots/basket-cross-sell.png" alt="Basket & Cross-Sell" width="100%"> |

</details>

---

## Skills Demonstrated

| Area | What this project shows |
|---|---|
| Business analysis | Business questions → KPIs → insights → prioritised recommendations with impact, owner and KPI |
| SQL (MySQL) | Bulk loading, layered tables (`raw_` / `core_` / `ref_`), data-quality logging, primary & foreign keys |
| Data quality | Missing values, duplicates, orphan records, date and numeric business rules – issues flagged and documented |
| Statistics | Mann–Whitney U, Kruskal–Wallis, chi-square, effect sizes (Cliff's delta, Cramér's V), regression with controls |
| Analytics | RFM segmentation, cohort retention, market-basket analysis (support, confidence, lift) |
| Power BI | Data modelling, 50 DAX measures (time intelligence, Pareto, cohorts), interactive design |

---

## Limitations and Next Steps

- **Associations, not causes.** The regression controls for state, category, freight and basket size, but late delivery is not randomly assigned. An A/B test (recommendation 2) is the way to confirm the effect on repeat purchases.
- **Short, partial window.** Data runs from Sep 2016 to Aug 2018; 2016 has only 3 sparse months. Growth is compared like for like (Jan–Aug), and cohort retention only counts cohorts that can be observed.
- **No cost or margin data.** Revenue is what customers paid (GMV, incl. freight), not Olist's commission or profit, so the impact estimates are revenue, not profit.
- **Anonymised customers.** `customer_unique_id` is the best available customer key; the same person with two accounts would count twice.
- **Next:** a late-delivery risk model using only information known at purchase, seller–customer distance from the geolocation data, and topic analysis of 1–2★ review text.

---

## How to Reproduce

<details>
<summary><b>Step-by-step instructions</b></summary>

1. **Get the data:** download the 9 CSV files from Kaggle into `data/raw/` ([instructions](data/README.md)).
2. **SQL:** run `sql/01_…` to `sql/18_…` in order in MySQL 8 ([run order](sql/README.md)), then export the `core_` and `ref_` tables to CSV into `notebooks/`. *No MySQL?* Run `python notebooks/00_build_core_tables.py data/raw notebooks` instead; it applies the same rules ([details](notebooks/README.md#building-the-inputs-without-mysql)).
3. **Python:** install Python 3.12 and the packages:
   ```bash
   pip install -r requirements.txt
   ```
   Then run `notebooks/01_data_quality.ipynb` and `notebooks/02_feature_engineering_eda.ipynb` from top to bottom ([details](notebooks/README.md)).
4. **Power BI:** open `powerbi/Olist_360.pbip` in Power BI Desktop, set the **ProjectFolder** parameter to the repository's `notebooks\` folder and click **Refresh**. The report reads the notebook outputs directly ([details](notebooks/README.md#refreshing-the-power-bi-report)).

</details>

---

## Repository Structure

<details>
<summary><b>Show the folder tree</b></summary>

```text
olist-360-powerbi-dashboard/
├── README.md
├── LICENSE                      MIT license (code and documentation)
├── DATA_NOTICE.md               dataset license and attribution (CC BY-NC-SA 4.0)
├── requirements.txt             pinned Python packages
├── sql/                         18 MySQL scripts, run in order + README (run order)
├── notebooks/
│   ├── 01_data_quality.ipynb
│   ├── 02_feature_engineering_eda.ipynb
│   └── README.md                inputs, outputs and run order
├── powerbi/
│   ├── Olist_360.pbip           open this file in Power BI Desktop
│   ├── Olist_360.Report/        report definition (PBIR)
│   ├── Olist_360.SemanticModel/ data model and DAX measures (TMDL)
│   └── measures.md              list of all DAX measures
├── docs/kpi_definitions.md      one definition per KPI + impact assumptions
├── dashboards/
│   ├── screenshots/             one image per dashboard page (2,400 px)
│   └── olist-360-dashboard.pdf  all 8 pages exported from Power BI
├── assets/charts/               README charts (built by notebook 02)
├── assets/brand/                social preview image
├── report/
│   ├── executive-summary.pdf    2-page summary for managers
│   ├── olist-360-deck.pptx/.pdf 10-slide presentation
│   └── project-report.pdf       full project report
└── data/README.md               how to download the dataset (data is not stored here)
```

</details>

---

## Data Source & License

- **Dataset:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle) – about 100k anonymized orders from 2016–2018.
- **Data license:** CC BY-NC-SA 4.0, owned by Olist. The data is not redistributed in this repository; see [DATA_NOTICE.md](DATA_NOTICE.md) and [data/README.md](data/README.md).
- **Code & documentation:** [MIT License](LICENSE).

This is an independent portfolio project, not affiliated with or endorsed by Olist.

---

## About the Author

**Ramy Safwat** – Business Analyst (MBA). This project is part of my data analytics portfolio.

- LinkedIn: [Ramy-Safwat-MBA-BusinessAnalyst](https://www.linkedin.com/in/Ramy-Safwat-MBA-BusinessAnalyst)
- Portfolio: [datascienceportfol.io/PortfolioGallery](https://datascienceportfol.io/PortfolioGallery)
- GitHub: [RamySafwatBusinessAnalyst](https://github.com/RamySafwatBusinessAnalyst) – see also [RavenStack churn analysis](https://github.com/RamySafwatBusinessAnalyst/Ravenstack-churn-analysis)

Feedback on this project is welcome through LinkedIn or a GitHub issue.
