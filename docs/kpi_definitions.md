# KPI Definitions

One definition per KPI, used the same way in the README, the reports, the notebooks and the Power BI model.
The DAX for each measure is in [powerbi/measures.md](../powerbi/measures.md).

## Data window

| Item | Value |
|---|---|
| Orders in the dataset | 99,441 (Sep 2016 – Oct 2018) |
| Months with complete data | Jan 2017 – Aug 2018. 2016 has only 3 sparse months, and Sep–Oct 2018 hold 20 orders in total |
| Last complete month | **August 2018**. Used to censor cohort retention (see below) |
| Like-for-like growth | Jan–Aug 2018 vs Jan–Aug 2017. Calendar years are never compared directly, because 2016 and 2018 are partial |

## Sales

| KPI | Definition | Notes |
|---|---|---|
| **Revenue (GMV)** | Sum of what customers paid (`payment_value`, all payment rows of an order), **including freight**, for all orders except `canceled` and `unavailable` = **R$ 15.74M** | This is gross merchandise value, not Olist's own revenue (Olist earns a commission on it). DAX: `Total Revenue` |
| Product revenue | Sum of item prices (`price`), without freight, same order scope = R$ 13.49M | DAX: `Product Revenue` |
| Freight revenue | Sum of `freight_value`, same order scope = R$ 2.24M | DAX: `Freight Revenue` |
| Orders | Distinct `order_id` | |
| Average order value (AOV) | Revenue ÷ orders = R$ 160 | |

## Delivery and satisfaction

| KPI | Definition | Notes |
|---|---|---|
| Delivered orders | Orders with status `delivered` | Denominator of the late rate |
| Late order | A delivered order whose delivery date (calendar day) is after the estimated delivery date | Same-day delivery counts as on time |
| **Late delivery rate** | Late orders ÷ delivered orders = 6,534 ÷ 96,478 = **6.8%** | Cancelled or undelivered orders cannot be late, so they are not in the denominator. State rates use the same rule (AL 21.4%, MA 17.4%, SE 15.2%) |
| Delay (days) | Delivery date − estimated date, in calendar days | Groups used: on time, 1 day, 2–3 days, more than 3 days |
| Review score | Average of the 1–5 review score, each order counted once | Orders with several reviews use their average |

## Customers and retention

| KPI | Definition | Notes |
|---|---|---|
| Customer | `customer_unique_id` (96,096). `customer_id` is a per-order key in this dataset and is not used to count customers | |
| Repeat customer | A customer with 2 or more distinct orders | 3.1% of customers |
| Cohort | All customers whose first order falls in the same month | |
| **Retention M*k*** | Share of a cohort that orders again *k* months after the first order | Only cohorts whose month *k* is on or before August 2018 are counted. Without this, recent cohorts that cannot be observed yet would pull the rate down. Result: **M1 0.51%, M2 0.34%, M3 0.26%** (returning customers ÷ customers in the eligible cohorts) |
| **No repeat M1** | 1 − Retention M1 | A marketplace has no subscription or contract end, so this project does not use the word "churn". A customer without a repeat order has *not bought again yet*, not *left* |
| RFM segment | Recency, frequency and monetary scores (quintiles) combined into 7 named segments | Recency is measured from the day after the last order in the data |

## Basket

| KPI | Definition | Notes |
|---|---|---|
| Multi-category order | An order with items from 2 or more product categories | 0.8% of orders with items |
| Support / confidence / lift | Standard association-rule measures, computed on multi-category orders | Strong rules: support ≥ 1%, confidence ≥ 30% and lift > 1.2 |
| CrossSell Score | Lift × confidence × support of a category pair | A ranking aid for the dashboard, not a probability |

## Uncertainty of the two key effects

95% bootstrap confidence intervals (2,000 resamples), computed in notebook 2, section *Dashboard KPI Check*.

| Effect | Estimate | 95% CI | Groups |
|---|---:|---:|---|
| Review score, late vs on-time orders | **−1.94★** | −1.98 to −1.90 | 6,382 late vs 92,291 on-time orders |
| Repeat rate, first order late vs on-time | **−0.91 pp** (3.32% vs 4.23%) | −1.49 to −0.30 pp | 3,677 vs 51,848 customers (first order before March 2018) |

Both intervals exclude zero. The regression estimate after controls (−1.93★, 95% CI −1.97 to −1.89) is almost the same as the raw gap.

## Impact estimates: assumptions and ranges

These are simple scenarios on the 2016–2018 data, not forecasts. Each one keeps every other number unchanged.

| # | Recommendation | Formula | Low | Base | High |
|---|---|---|---|---|---|
| 1 | Cut late deliveries | Delivered orders (96,478) × (6.77% − target rate) | Target 5% → ≈ 1,710 fewer late orders, ≈ +0.03★ | Target 4% → ≈ **2,670** fewer late orders, ≈ **+0.05★** | Target 3% → ≈ 3,640 fewer late orders, ≈ +0.07★ |
| 2 | Win the second order | Customers (96,096) × (target repeat rate − 3.1%) × one extra order at the average order value (R$160) | 3.5% → ≈ 385 customers, ≈ R$62K | 4.0% → ≈ **865** customers, ≈ **R$139K** | 4.5% → ≈ 1,345 customers, ≈ R$216K |
| 3 | "Frequently bought together" bundles | Extra multi-category orders × median value of an added item (R$78.80) | 2% share → ≈ 1,187 orders, ≈ **R$94K** | – | 3% share → ≈ 2,174 orders, ≈ **R$171K** |

How the review-score effect is estimated: each avoided late order moves from the late average to the on-time average, a gain of 1.93★ (the regression estimate after controls). Spread over about 97,900 reviewed orders, 2,670 orders × 1.93★ ≈ +0.05★ on the overall average.

Main assumptions:
- Late orders that are avoided behave like on-time orders. The regression controls for state, category, freight and basket size, but the result is still an association, not a proven cause.
- Each extra repeat customer places one extra order at the current average order value.
- Bundles add items to existing orders and do not replace other purchases.
