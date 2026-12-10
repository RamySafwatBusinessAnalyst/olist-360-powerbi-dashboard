# DAX Measures

All **62 measures** of the Power BI model (table `Dax_Measures` in [`Olist_360.SemanticModel`](Olist_360.SemanticModel/)).
Generated from the model files, so the DAX below is exactly what the report uses. Each measure has the same description and display folder in the model (visible in Power BI Desktop when you hover over a measure).

KPI definitions used across the README, report and dashboard are in [docs/kpi_definitions.md](../docs/kpi_definitions.md).

## Overview

### 1. Sales

| Measure | What it shows | Format |
|---|---|---|
| `Total Revenue` | Gross merchandise value (GMV): customer payments including freight, for all orders except cancelled and unavailable ones (R$) | R$ #,0.00 |
| `Product Revenue` | Item prices only, without freight, same order scope as Total Revenue (R$) | R$ #,0.00 |
| `Freight Revenue` | Freight charged to customers, same order scope as Total Revenue (R$) | R$ #,0.00 |
| `Total Orders` | Number of distinct orders | #,0 |
| `AOV` | Average order value = revenue ÷ orders, for the orders in the current filter (R$) | R$ #,0.00 |
| `Revenue Growth % (Auto)` | Growth vs the previous month, quarter or year; adapts to the level shown in the chart | 0.00% |
| `Revenue Moving Avg (Auto)` | Moving average of revenue (3 months, 2 quarters or 2 years, depending on the level shown) | R$ #,0.00 |
| `AOV Prev Month` | AOV in the previous month | R$ #,0.00 |
| `AOV Prev Year` | AOV in the same period last year | R$ #,0.00 |
| `AOV MoM %` | Change in average order value vs the previous month | ▲ 0.0%;▼ 0.0% |
| `AOV YoY %` | Change in average order value vs the same period last year | ▲ 0.0%;▼ 0.0% |

### 2. Category

| Measure | What it shows | Format |
|---|---|---|
| `Category_Revenue` | Revenue of the orders that contain the selected categories | R$ #,0.00 |
| `Category_Orders` | Orders that contain the selected categories | #,0 |
| `Category Rank` | Rank of each category by revenue | 0 |
| `Cumulative Category Revenue` | Running total of revenue from the top category down (Pareto) | R$ #,0.00 |
| `Cumulative Revenue %` | Running share of revenue (Pareto curve) | 0.00% |
| `Category Revenue Prev Month` | Category revenue in the previous month | R$ #,0.00 |
| `Category Revenue Prev Year` | Category revenue in the same period last year | R$ #,0.00 |
| `Category_Revenue MoM %` | Month-over-month change in category revenue | ▲ 0.0%;▼ 0.0% |
| `Category Revenue YoY %` | Year-over-year change in category revenue | ▲ 0.0%;▼ 0.0% |
| `Category_Revenue YTD` | Category revenue year to date | R$ #,0.00 |
| `Category_Revenue Prev Quarter` | Category revenue in the previous quarter | R$ #,0.00 |
| `Category_Revenue QoQ %` | Quarter-over-quarter change in category revenue | 0.00% |
| `Category_Revenue QTD` | Category revenue quarter to date | R$ #,0.00 |
| `Category_Revenue QTD Prev Year` | Quarter-to-date category revenue in the same quarter last year | R$ #,0.00 |
| `Category_Revenue QTD YoY %` | Quarter-to-date change in category revenue vs last year | 0.00% |
| `Category Orders Prev Month` | Category orders in the previous month | 0 |
| `Category Orders Prev Year` | Category orders in the same period last year | 0 |
| `Category Orders MoM %` | Month-over-month change in category orders | ▲ 0.0%;▼ 0.0% |
| `Category Orders YoY %` | Year-over-year change in category orders | ▲ 0.0%;▼ 0.0% |
| `Category Orders YTD` | Category orders year to date | 0 |

### 3. Delivery & Satisfaction

| Measure | What it shows | Format |
|---|---|---|
| `Delivered Orders` | Orders with status delivered; the denominator of the late delivery rate | #,0 |
| `Late Orders` | Delivered orders that arrived after the estimated delivery date | #,0 |
| `On Time Orders` | Delivered orders that arrived on or before the estimated delivery date | #,0 |
| `Late Delivery Rate` | Late orders ÷ delivered orders | 0.00% |
| `On-Time Rate` | On-time orders ÷ delivered orders | 0.00% |
| `Late Orders Prev Month` | Late orders in the previous month | #,0 |
| `Late Orders Prev Year` | Late orders in the same period last year | #,0 |
| `Late Orders MoM %` | Change in late orders vs the previous month | ▲ 0.0%;▼ 0.0% |
| `Late Orders YoY %` | Change in late orders vs the same period last year | ▲ 0.0%;▼ 0.0% |
| `Late Delivery Prev Month` | Late delivery rate in the previous month | 0.00% |
| `Late Delivery Prev Year` | Late delivery rate in the same period last year | 0.00% |
| `Late Delivery MoM %` | Month-over-month change in the late delivery rate | 0.00% |
| `Late Delivery YoY %` | Year-over-year change in the late delivery rate | 0.00% |
| `Avg Review Score (Order Level)` | Average review score (1 to 5), each order counted once | 0.00 |

### 4. Cohort Retention

| Measure | What it shows | Format |
|---|---|---|
| `Last Complete Month` | Last month with complete order data (August 2018); later cohort months are not observed yet | yyyy-mm |
| `Total Cohort Size` | Number of new customers in the selected cohorts | #,0 |
| `Retention Rate %` | Share of a cohort that bought again in a given month (heatmap); months after the last complete month are blank | 0.00% |
| `Retention M1 %` | Share of new customers who buy again 1 month after their first order; only cohorts that can be observed for 1 month | 0.00% |
| `Retention M2 %` | Share of new customers who buy again in month 2; only cohorts that can be observed for 2 months | 0.00% |
| `Retention M3 %` | Share of new customers who buy again in month 3; only cohorts that can be observed for 3 months | 0.00% |
| `Avg Retention (M1-M3)` | Average of the month 1, 2 and 3 retention rates | 0.00% |
| `No Repeat M1 %` | 1 − Retention M1 %: share of new customers with no repeat purchase in month 1 (a marketplace has no contract end, so this is not churn) | 0.00% |

### 5. Basket

| Measure | What it shows | Format |
|---|---|---|
| `CrossSell Score` | Rule strength = lift × confidence × support of the selected category pair (higher = better bundle candidate) | 0.000 |

### 6. Card colours

Font colours for the "vs prior month" and "vs prior year" labels on the KPI cards: green = better, red = worse, grey = no change or no data. For late orders, a fall is green.

| Measure | Colours the label of |
|---|---|
| `Colour Revenue MoM` | `Category_Revenue MoM %` |
| `Colour Revenue YoY` | `Category Revenue YoY %` |
| `Colour Orders MoM` | `Category Orders MoM %` |
| `Colour Orders YoY` | `Category Orders YoY %` |
| `Colour AOV MoM` | `AOV MoM %` |
| `Colour AOV YoY` | `AOV YoY %` |
| `Colour Late Orders MoM` | `Late Orders MoM %` |
| `Colour Late Orders YoY` | `Late Orders YoY %` |

## DAX code

### 1. Sales

<details>
<summary><code>Total Revenue</code></summary>

```dax
-- Gross merchandise value (GMV): what customers paid, including freight,
-- for all orders except cancelled and unavailable ones
CALCULATE (
    SUM ( orders_features[payment_revenue] ),
    NOT orders_features[order_status] IN { "canceled", "unavailable" }
)
```

</details>

<details>
<summary><code>Product Revenue</code></summary>

```dax
-- Item prices only (no freight), same order scope as Total Revenue
CALCULATE (
    SUM ( orders_features[order_items_total_price] ),
    NOT orders_features[order_status] IN { "canceled", "unavailable" }
)
```

</details>

<details>
<summary><code>Freight Revenue</code></summary>

```dax
CALCULATE (
    SUM ( orders_features[order_items_total_freight] ),
    NOT orders_features[order_status] IN { "canceled", "unavailable" }
)
```

</details>

<details>
<summary><code>Total Orders</code></summary>

```dax
VAR Result =
    DISTINCTCOUNT ( orders_features[order_id] )
RETURN
IF(
    ISBLANK(Result),
    BLANK(),
    Result
)
```

</details>

<details>
<summary><code>AOV</code></summary>

```dax
DIVIDE ( [Category_Revenue], [Category_Orders] )
```

</details>

<details>
<summary><code>Revenue Growth % (Auto)</code></summary>

```dax
VAR CurrentValue =
    [Total Revenue]

VAR PrevValue =
    SWITCH(
        TRUE(),

        /* At Month level: compare with the previous month */
        ISINSCOPE( Calendar[YearMonth] ),
            CALCULATE( [Total Revenue], DATEADD( Calendar[Date], -1, MONTH ) ),

        /* At Quarter level: compare with the previous quarter */
        ISINSCOPE( 'Calendar'[Quarter] ),
            CALCULATE( [Total Revenue], DATEADD( Calendar[Date], -1, QUARTER ) ),

        /* At Year level: compare with the previous year */
        ISINSCOPE( Calendar[Year] ),
            CALCULATE( [Total Revenue], DATEADD( Calendar[Date], -1, YEAR ) ),

        /* Default fallback */
        CALCULATE( [Total Revenue], DATEADD( Calendar[Date], -1, YEAR ) )
    )

RETURN
IF(
    ISBLANK(PrevValue) || PrevValue = 0,
    BLANK(),
    DIVIDE( CurrentValue - PrevValue, PrevValue )
)
```

</details>

<details>
<summary><code>Revenue Moving Avg (Auto)</code></summary>

```dax
SWITCH(
    TRUE(),

    /* Month level: average of last 3 months (monthly totals) */
    ISINSCOPE(Calendar[YearMonth]),
    VAR LastM = MAX(Calendar[MonthStart])
    VAR Months =
        TOPN(
            3,
            FILTER(ALL(Calendar[MonthStart]), Calendar[MonthStart] <= LastM),
            Calendar[MonthStart], DESC
        )
    RETURN
        AVERAGEX(Months, CALCULATE([Total Revenue])),

    /* Quarter level: average of last 2 quarters (quarter totals) */
    ISINSCOPE(Calendar[Quarter]),
    VAR LastQ = MAX(Calendar[Quarter_Start])
    VAR Quarters =
        TOPN(
            2,
            FILTER(ALL('Calendar'[Quarter_Start]), 'Calendar'[Quarter_Start] <= LastQ),
            Calendar[Quarter_Start], DESC
        )
    RETURN
        AVERAGEX(Quarters, CALCULATE([Total Revenue])),

    /* Year level: average of last 2 years (year totals) */
    ISINSCOPE(Calendar[Year]),
    VAR LastY = MAX(Calendar[Year])
    VAR Years =
        TOPN(
            2,
            FILTER(ALL(Calendar[Year]), Calendar[Year] <= LastY),
            Calendar[Year], DESC
        )
    RETURN
        AVERAGEX(Years, CALCULATE([Total Revenue])),

    /* Default fallback */
    BLANK()
)
```

</details>

<details>
<summary><code>AOV Prev Month</code></summary>

```dax
VAR Prev =
    CALCULATE(
        [AOV],
        DATEADD( Calendar[Date], -1, MONTH )
    )
RETURN
IF( ISBLANK(Prev), BLANK(), Prev )
```

</details>

<details>
<summary><code>AOV Prev Year</code></summary>

```dax
VAR Prev =
    CALCULATE(
        [AOV],
        DATEADD( Calendar[Date], -1, YEAR )
    )
RETURN
IF( ISBLANK(Prev), BLANK(), Prev )
```

</details>

<details>
<summary><code>AOV MoM %</code></summary>

```dax
VAR Prev = [AOV Prev Month]
RETURN
    IF ( ISBLANK ( Prev ), BLANK (), DIVIDE ( [AOV] - Prev, Prev ) )
```

</details>

<details>
<summary><code>AOV YoY %</code></summary>

```dax
VAR Prev = [AOV Prev Year]
RETURN
    IF ( ISBLANK ( Prev ), BLANK (), DIVIDE ( [AOV] - Prev, Prev ) )
```

</details>

### 2. Category

<details>
<summary><code>Category_Revenue</code></summary>

```dax
CALCULATE(
    [Total Revenue],
    TREATAS(
        VALUES(order_items_category_features[order_id]),
        orders_features[order_id]
    )
)
```

</details>

<details>
<summary><code>Category_Orders</code></summary>

```dax
VAR Result =
    CALCULATE(
        [Total Orders],
        TREATAS(
            VALUES(order_items_category_features[order_id]),
            orders_features[order_id]
        )
    )
RETURN
IF(
    ISBLANK(Result),
    BLANK(),
    Result
)
```

</details>

<details>
<summary><code>Category Rank</code></summary>

```dax
RANKX(
    ALL( order_items_category_features[product_category_name_english] ),
    [Category_Revenue],
    ,
    DESC,
    DENSE
)
```

</details>

<details>
<summary><code>Cumulative Category Revenue</code></summary>

```dax
VAR r = [Category Rank]
RETURN
CALCULATE(
    [Category_Revenue],
    FILTER(
        ALL( order_items_category_features[product_category_name_english] ),
        [Category Rank] <= r
    )
)
```

</details>

<details>
<summary><code>Cumulative Revenue %</code></summary>

```dax
DIVIDE(
    [Cumulative Category Revenue],
    CALCULATE(
        [Category_Revenue],
        ALL( order_items_category_features[product_category_name_english] )
    )
)
```

</details>

<details>
<summary><code>Category Revenue Prev Month</code></summary>

```dax
VAR Prev =
    CALCULATE(
        [Total Revenue],
        DATEADD(Calendar[Date], -1, MONTH),
        TREATAS(
            ALL(order_items_category_features[order_id]),
            orders_features[order_id]
        )
    )
RETURN
IF( ISBLANK(Prev), BLANK(), Prev )
```

</details>

<details>
<summary><code>Category Revenue Prev Year</code></summary>

```dax
CALCULATE(
    [Total Revenue],
    DATEADD(Calendar[Date], -1, YEAR),
    TREATAS(
        ALL(order_items_category_features[order_id]),
        orders_features[order_id]
    )
)
```

</details>

<details>
<summary><code>Category_Revenue MoM %</code></summary>

```dax
VAR Prev = [Category Revenue Prev Month]
RETURN
IF(
    ISBLANK(Prev),
    BLANK(),
    DIVIDE([Category_Revenue] - Prev, Prev)
)
```

</details>

<details>
<summary><code>Category Revenue YoY %</code></summary>

```dax
VAR Prev = [Category Revenue Prev Year]
RETURN
IF(
    ISBLANK(Prev),
    BLANK(),
    DIVIDE(
        [Category_Revenue] - Prev,
        Prev
    )
)
```

</details>

<details>
<summary><code>Category_Revenue YTD</code></summary>

```dax
VAR YTD_Value =
    TOTALYTD ( [Total Revenue], Calendar[Date] )
RETURN
IF(
    ISBLANK(YTD_Value),
    BLANK(),
    YTD_Value
)
```

</details>

<details>
<summary><code>Category_Revenue Prev Quarter</code></summary>

```dax
CALCULATE(
    [Category_Revenue],
    DATEADD(Calendar[Date], -1, QUARTER)
)
```

</details>

<details>
<summary><code>Category_Revenue QoQ %</code></summary>

```dax
VAR Prev = [Category_Revenue Prev Quarter]
RETURN
IF(
    ISBLANK(Prev),
    BLANK(),
    DIVIDE([Category_Revenue] - Prev, Prev)
)
```

</details>

<details>
<summary><code>Category_Revenue QTD</code></summary>

```dax
TOTALQTD(
    [Category_Revenue],
    Calendar[Date]
)
```

</details>

<details>
<summary><code>Category_Revenue QTD Prev Year</code></summary>

```dax
CALCULATE(
    [Category_Revenue QTD],
    DATEADD(Calendar[Date], -1, YEAR)
)
```

</details>

<details>
<summary><code>Category_Revenue QTD YoY %</code></summary>

```dax
VAR Prev = [Category_Revenue QTD Prev Year]
RETURN
IF(
    ISBLANK(Prev),
    BLANK(),
    DIVIDE([Category_Revenue QTD] - Prev, Prev)
)
```

</details>

<details>
<summary><code>Category Orders Prev Month</code></summary>

```dax
CALCULATE(
    [Total Orders],
    DATEADD(Calendar[Date], -1, MONTH),
    TREATAS(
        ALL(order_items_category_features[order_id]),
        orders_features[order_id]
    )
)
```

</details>

<details>
<summary><code>Category Orders Prev Year</code></summary>

```dax
CALCULATE(
    [Total Orders],
    DATEADD(Calendar[Date], -1, YEAR),
    TREATAS(
        ALL(order_items_category_features[order_id]),
        orders_features[order_id]
    )
)
```

</details>

<details>
<summary><code>Category Orders MoM %</code></summary>

```dax
VAR Prev = [Category Orders Prev Month]
RETURN
IF(
    ISBLANK(Prev),
    BLANK(),
    DIVIDE(
        [Category_Orders] - Prev,
        Prev
    )
)
```

</details>

<details>
<summary><code>Category Orders YoY %</code></summary>

```dax
VAR Prev = [Category Orders Prev Year]
RETURN
IF(
    ISBLANK(Prev),
    BLANK(),
    DIVIDE(
        [Category_Orders] - Prev,
        Prev
    )
)
```

</details>

<details>
<summary><code>Category Orders YTD</code></summary>

```dax
VAR Result =
    CALCULATE(
        [Category_Orders],
        DATESYTD( Calendar[Date] )
    )
RETURN
IF(
    ISBLANK(Result),
    BLANK(),
    Result
)
```

</details>

### 3. Delivery & Satisfaction

<details>
<summary><code>Delivered Orders</code></summary>

```dax
CALCULATE (
    [Total Orders],
    orders_features[order_status] = "delivered"
)
```

</details>

<details>
<summary><code>Late Orders</code></summary>

```dax
CALCULATE (
    [Total Orders],
    orders_features[order_status] = "delivered",
    orders_features[is_late_delivery] = TRUE ()
)
```

</details>

<details>
<summary><code>On Time Orders</code></summary>

```dax
[Delivered Orders] - [Late Orders]
```

</details>

<details>
<summary><code>Late Delivery Rate</code></summary>

```dax
-- Late orders as a share of DELIVERED orders (cancelled or undelivered orders cannot be late)
DIVIDE ( [Late Orders], [Delivered Orders] )
```

</details>

<details>
<summary><code>On-Time Rate</code></summary>

```dax
DIVIDE ( [On Time Orders], [Delivered Orders] )
```

</details>

<details>
<summary><code>Late Orders Prev Month</code></summary>

```dax
CALCULATE ( [Late Orders], DATEADD ( Calendar[Date], -1, MONTH ) )
```

</details>

<details>
<summary><code>Late Orders Prev Year</code></summary>

```dax
CALCULATE ( [Late Orders], DATEADD ( Calendar[Date], -1, YEAR ) )
```

</details>

<details>
<summary><code>Late Orders MoM %</code></summary>

```dax
VAR Prev = [Late Orders Prev Month]
RETURN
    IF ( ISBLANK ( Prev ), BLANK (), DIVIDE ( [Late Orders] - Prev, Prev ) )
```

</details>

<details>
<summary><code>Late Orders YoY %</code></summary>

```dax
VAR Prev = [Late Orders Prev Year]
RETURN
    IF ( ISBLANK ( Prev ), BLANK (), DIVIDE ( [Late Orders] - Prev, Prev ) )
```

</details>

<details>
<summary><code>Late Delivery Prev Month</code></summary>

```dax
CALCULATE(
    [Late Delivery Rate],
    DATEADD(Calendar[Date], -1, MONTH)
)
```

</details>

<details>
<summary><code>Late Delivery Prev Year</code></summary>

```dax
CALCULATE(
    [Late Delivery Rate],
    SAMEPERIODLASTYEAR(Calendar[Date])
)
```

</details>

<details>
<summary><code>Late Delivery MoM %</code></summary>

```dax
VAR Prev = [Late Delivery Prev Month]
RETURN
DIVIDE([Late Delivery Rate] - Prev, Prev)
```

</details>

<details>
<summary><code>Late Delivery YoY %</code></summary>

```dax
VAR Prev = [Late Delivery Prev Year]
RETURN
DIVIDE([Late Delivery Rate] - Prev, Prev)
```

</details>

<details>
<summary><code>Avg Review Score (Order Level)</code></summary>

```dax
AVERAGEX(
    VALUES( core_reviews_clean[order_id] ),
    CALCULATE( AVERAGE( core_reviews_clean[review_score] ) )
)
```

</details>

### 4. Cohort Retention

<details>
<summary><code>Last Complete Month</code></summary>

```dax
-- Order data after August 2018 is only a handful of test orders (Sep: 16, Oct: 4),
-- so August 2018 is the last month that can be observed in full.
DATE ( 2018, 8, 1 )
```

</details>

<details>
<summary><code>Total Cohort Size</code></summary>

```dax
SUMX(
    FILTER(cohort_retention, cohort_retention[cohort_index] = 0),
    cohort_retention[cohort_size]
)
```

</details>

<details>
<summary><code>Retention Rate %</code></summary>

```dax
-- Share of the cohort that bought again in a given month index.
-- Cells after the last complete month are left blank (not observed yet).
VAR Rate =
    DIVIDE (
        SUM ( cohort_retention[active_customers] ),
        SUM ( cohort_retention[cohort_size] )
    )
VAR CohortStart = SELECTEDVALUE ( cohort_retention[cohort_period] )
VAR MonthIndex = SELECTEDVALUE ( cohort_retention[cohort_index] )
-- SELECTEDVALUE returns blank on totals, so the check only runs on single cells.
VAR IsUnobserved =
    NOT ISBLANK ( CohortStart )
        && NOT ISBLANK ( MonthIndex )
        && EDATE ( CohortStart, MonthIndex ) > [Last Complete Month]
RETURN
    IF ( IsUnobserved, BLANK (), Rate )
```

</details>

<details>
<summary><code>Retention M1 %</code></summary>

```dax
-- Share of each cohort that bought again in month 1 after the first purchase.
-- Only cohorts whose month 1 falls on or before the last complete month are counted,
-- so recent cohorts that cannot be observed yet do not pull the rate down.
VAR LastMonth = [Last Complete Month]
VAR EligibleCohorts =
    FILTER (
        CALCULATETABLE (
            VALUES ( cohort_retention[cohort_period] ),
            REMOVEFILTERS ( cohort_retention[cohort_index] )
        ),
        EDATE ( cohort_retention[cohort_period], 1 ) <= LastMonth
    )
VAR CohortCustomers =
    CALCULATE (
        SUM ( cohort_retention[cohort_size] ),
        REMOVEFILTERS ( cohort_retention[cohort_index] ),
        cohort_retention[cohort_index] = 0,
        KEEPFILTERS ( EligibleCohorts )
    )
VAR ReturningCustomers =
    CALCULATE (
        SUM ( cohort_retention[active_customers] ),
        REMOVEFILTERS ( cohort_retention[cohort_index] ),
        cohort_retention[cohort_index] = 1,
        KEEPFILTERS ( EligibleCohorts )
    )
RETURN
    DIVIDE ( ReturningCustomers, CohortCustomers )
```

</details>

<details>
<summary><code>Retention M2 %</code></summary>

```dax
-- Share of each cohort that bought again in month 2 after the first purchase.
-- Only cohorts whose month 2 falls on or before the last complete month are counted,
-- so recent cohorts that cannot be observed yet do not pull the rate down.
VAR LastMonth = [Last Complete Month]
VAR EligibleCohorts =
    FILTER (
        CALCULATETABLE (
            VALUES ( cohort_retention[cohort_period] ),
            REMOVEFILTERS ( cohort_retention[cohort_index] )
        ),
        EDATE ( cohort_retention[cohort_period], 2 ) <= LastMonth
    )
VAR CohortCustomers =
    CALCULATE (
        SUM ( cohort_retention[cohort_size] ),
        REMOVEFILTERS ( cohort_retention[cohort_index] ),
        cohort_retention[cohort_index] = 0,
        KEEPFILTERS ( EligibleCohorts )
    )
VAR ReturningCustomers =
    CALCULATE (
        SUM ( cohort_retention[active_customers] ),
        REMOVEFILTERS ( cohort_retention[cohort_index] ),
        cohort_retention[cohort_index] = 2,
        KEEPFILTERS ( EligibleCohorts )
    )
RETURN
    DIVIDE ( ReturningCustomers, CohortCustomers )
```

</details>

<details>
<summary><code>Retention M3 %</code></summary>

```dax
-- Share of each cohort that bought again in month 3 after the first purchase.
-- Only cohorts whose month 3 falls on or before the last complete month are counted,
-- so recent cohorts that cannot be observed yet do not pull the rate down.
VAR LastMonth = [Last Complete Month]
VAR EligibleCohorts =
    FILTER (
        CALCULATETABLE (
            VALUES ( cohort_retention[cohort_period] ),
            REMOVEFILTERS ( cohort_retention[cohort_index] )
        ),
        EDATE ( cohort_retention[cohort_period], 3 ) <= LastMonth
    )
VAR CohortCustomers =
    CALCULATE (
        SUM ( cohort_retention[cohort_size] ),
        REMOVEFILTERS ( cohort_retention[cohort_index] ),
        cohort_retention[cohort_index] = 0,
        KEEPFILTERS ( EligibleCohorts )
    )
VAR ReturningCustomers =
    CALCULATE (
        SUM ( cohort_retention[active_customers] ),
        REMOVEFILTERS ( cohort_retention[cohort_index] ),
        cohort_retention[cohort_index] = 3,
        KEEPFILTERS ( EligibleCohorts )
    )
RETURN
    DIVIDE ( ReturningCustomers, CohortCustomers )
```

</details>

<details>
<summary><code>Avg Retention (M1-M3)</code></summary>

```dax
AVERAGEX (
    { [Retention M1 %], [Retention M2 %], [Retention M3 %] },
    [Value]
)
```

</details>

<details>
<summary><code>No Repeat M1 %</code></summary>

```dax
-- Share of each cohort that did NOT buy again in month 1.
-- A marketplace has no contract end, so this is "no repeat purchase yet", not churn.
1 - [Retention M1 %]
```

</details>

### 5. Basket

<details>
<summary><code>CrossSell Score</code></summary>

```dax
VAR LiftVal = MAX(strong_basket_rules[lift])
VAR ConfVal = MAX(strong_basket_rules[confidence_A_to_B])
VAR SuppVal = MAX(strong_basket_rules[support])
RETURN
LiftVal * ConfVal * SuppVal
```

</details>

### 6. Card colours

<details>
<summary><code>Colour Revenue MoM</code></summary>

```dax
VAR Change = [Category_Revenue MoM %]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Change ) || Change = 0, "#6B6B6B",
        Change > 0, "#1E7B34",
        "#C62828"
    )
```

</details>

<details>
<summary><code>Colour Revenue YoY</code></summary>

```dax
VAR Change = [Category Revenue YoY %]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Change ) || Change = 0, "#6B6B6B",
        Change > 0, "#1E7B34",
        "#C62828"
    )
```

</details>

<details>
<summary><code>Colour Orders MoM</code></summary>

```dax
VAR Change = [Category Orders MoM %]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Change ) || Change = 0, "#6B6B6B",
        Change > 0, "#1E7B34",
        "#C62828"
    )
```

</details>

<details>
<summary><code>Colour Orders YoY</code></summary>

```dax
VAR Change = [Category Orders YoY %]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Change ) || Change = 0, "#6B6B6B",
        Change > 0, "#1E7B34",
        "#C62828"
    )
```

</details>

<details>
<summary><code>Colour AOV MoM</code></summary>

```dax
VAR Change = [AOV MoM %]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Change ) || Change = 0, "#6B6B6B",
        Change > 0, "#1E7B34",
        "#C62828"
    )
```

</details>

<details>
<summary><code>Colour AOV YoY</code></summary>

```dax
VAR Change = [AOV YoY %]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Change ) || Change = 0, "#6B6B6B",
        Change > 0, "#1E7B34",
        "#C62828"
    )
```

</details>

<details>
<summary><code>Colour Late Orders MoM</code></summary>

```dax
VAR Change = [Late Orders MoM %]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Change ) || Change = 0, "#6B6B6B",
        Change > 0, "#C62828",
        "#1E7B34"
    )
```

</details>

<details>
<summary><code>Colour Late Orders YoY</code></summary>

```dax
VAR Change = [Late Orders YoY %]
RETURN
    SWITCH (
        TRUE (),
        ISBLANK ( Change ) || Change = 0, "#6B6B6B",
        Change > 0, "#C62828",
        "#1E7B34"
    )
```

</details>
