# DAX Measures

All **45 measures** of the Power BI model (table `Dax_Measures` in [`Olist_360.SemanticModel`](Olist_360.SemanticModel/)).
Generated from the model files, so the DAX below is exactly what the report uses.

## Overview

### Core KPIs

| Measure | What it shows | Format |
|---|---|---|
| `Total Revenue` | Sum of payments per order (R$) | R$ 0.00 |
| `Total Orders` | Number of distinct orders | 0 |
| `AOV` | Average order value = revenue ÷ orders | R$ 0.00 |
| `Revenue Growth % (Auto)` | Growth vs the previous month, quarter or year – adapts to the level shown in the chart | 0.00% |
| `Revenue Moving Avg (Auto)` | Moving average of revenue (3 months / 2 quarters / 2 years, depending on level) | R$ 0.00 |
| `AOV Prev Month` | AOV in the previous month | R$ 0.00 |
| `AOV Prev Year` | AOV in the same period last year | R$ 0.00 |

### Category performance

| Measure | What it shows | Format |
|---|---|---|
| `Category_Revenue` | Revenue of the orders that contain the selected categories | R$ 0.00 |
| `Category_Orders` | Orders that contain the selected categories | 0 |
| `Category Rank` | Rank of each category by revenue | 0 |
| `Cumulative Category Revenue` | Running total of revenue from the top category down (Pareto) | R$ 0.00 |
| `Cumulative Revenue %` | Running share of revenue (Pareto curve) | 0.00% |
| `Category Revenue Prev Month` | Category revenue in the previous month | R$ 0.00 |
| `Category Revenue Prev Year` | Category revenue in the same period last year | R$ 0.00 |
| `Category_Revenue MoM %` | Month-over-month revenue change | 0.00% |
| `Category Revenue YoY %` | Year-over-year revenue change | 0.00% |
| `Category_Revenue YTD` | Revenue year to date | R$ 0.00 |
| `Category_Revenue Prev Quarter` | Category revenue in the previous quarter | R$ 0.00 |
| `Category_Revenue QoQ %` | Quarter-over-quarter revenue change | 0.00% |
| `Category_Revenue QTD` | Revenue quarter to date | R$ 0.00 |
| `Category_Revenue QTD Prev Year` | Quarter-to-date revenue in the same quarter last year | R$ 0.00 |
| `Category_Revenue QTD YoY %` | Quarter-to-date change vs last year | 0.00% |
| `Category Orders Prev Month` | Category orders in the previous month | 0 |
| `Category Orders Prev Year` | Category orders in the same period last year | 0 |
| `Category Orders MoM %` | Month-over-month change in orders | 0.00% |
| `Category Orders YoY %` | Year-over-year change in orders | 0.00% |
| `Category Orders YTD` | Orders year to date | 0 |

### Delivery & satisfaction

| Measure | What it shows | Format |
|---|---|---|
| `Late Delivery Rate` | Share of orders delivered after the promised date | 0.00% |
| `On-Time Rate` | 1 − late delivery rate | 0.00% |
| `Late Orders` | Number of late orders | 0 |
| `On Time Orders` | Number of orders delivered on or before the promised date | 0 |
| `Late Orders Prev Month` | Late orders in the previous month | 0 |
| `Late Orders Prev Year` | Late orders in the same period last year | 0 |
| `Late Delivery Prev Month` | Late delivery rate in the previous month | 0.00% |
| `Late Delivery Prev Year` | Late delivery rate in the same period last year | 0.00% |
| `Late Delivery MoM %` | Month-over-month change in the late rate | 0.00% |
| `Late Delivery YoY %` | Year-over-year change in the late rate | 0.00% |
| `Avg Review Score (Order Level)` | Average review score, each order counted once | 0.00 |

### Cohort retention

| Measure | What it shows | Format |
|---|---|---|
| `Total Cohort Size` | Number of new customers in the selected cohorts | #,0 |
| `Retention Rate %` | Active customers ÷ cohort size (used in the heatmap) | 0.00% |
| `Retention M1 %` | Share of customers who buy again 1 month after their first order | 0.00% |
| `Retention M3 %` | Share who buy again in month 3 | 0.00% |
| `Avg Retention (M1-M3)` | Average of the month 1, 2 and 3 retention rates | 0.00% |
| `Churn M1 %` | 1 − Retention M1 % | 0.00% |

### Basket & cross-sell

| Measure | What it shows | Format |
|---|---|---|
| `CrossSell Score` | Rule strength = lift × confidence × support (higher = better bundle candidate) | 0.000 |

## DAX code

### Core KPIs

<details>
<summary><code>Total Revenue</code></summary>

```dax
SUM ( orders_features[payment_revenue] )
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

### Category performance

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
    DIVIDE([Total Revenue] - Prev, Prev)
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

### Delivery & satisfaction

<details>
<summary><code>Late Delivery Rate</code></summary>

```dax
DIVIDE (
    CALCULATE ( [Total Orders], orders_features[is_late_delivery] = TRUE() ),
    [Total Orders]
)
```

</details>

<details>
<summary><code>On-Time Rate</code></summary>

```dax
1 - [Late Delivery Rate]
```

</details>

<details>
<summary><code>Late Orders</code></summary>

```dax
CALCULATE(
    [Total Orders],
    orders_features[is_late_delivery] = TRUE()
)
```

</details>

<details>
<summary><code>On Time Orders</code></summary>

```dax
CALCULATE(
    [Total Orders],
    orders_features[is_late_delivery] = FALSE()
)
```

</details>

<details>
<summary><code>Late Orders Prev Month</code></summary>

```dax
CALCULATE(
    CALCULATE(
        [Total Orders],
        orders_features[is_late_delivery] = TRUE()
    ),
    DATEADD( Calendar[Date], -1, MONTH )
)
```

</details>

<details>
<summary><code>Late Orders Prev Year</code></summary>

```dax
CALCULATE(
    CALCULATE(
        [Total Orders],
        orders_features[is_late_delivery] = TRUE()
    ),
    DATEADD( Calendar[Date], -1, YEAR )
)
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

### Cohort retention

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
DIVIDE (
    SUM ( cohort_retention[active_customers] ),
    SUM ( cohort_retention[cohort_size] )
)
```

</details>

<details>
<summary><code>Retention M1 %</code></summary>

```dax
VAR Den =
    CALCULATE(
        SUM(cohort_retention[cohort_size]),
        REMOVEFILTERS(cohort_retention[cohort_index]),
        cohort_retention[cohort_index] = 0
    )
VAR Num =
    CALCULATE(
        SUM(cohort_retention[active_customers]),
        REMOVEFILTERS(cohort_retention[cohort_index]),
        cohort_retention[cohort_index] = 1
    )
RETURN
DIVIDE(Num, Den)
```

</details>

<details>
<summary><code>Retention M3 %</code></summary>

```dax
VAR Den =
    CALCULATE(
        SUM(cohort_retention[cohort_size]),
        REMOVEFILTERS(cohort_retention[cohort_index]),
        cohort_retention[cohort_index] = 0
    )
VAR Num =
    CALCULATE(
        SUM(cohort_retention[active_customers]),
        REMOVEFILTERS(cohort_retention[cohort_index]),
        cohort_retention[cohort_index] = 3
    )
RETURN
DIVIDE(Num, Den)
```

</details>

<details>
<summary><code>Avg Retention (M1-M3)</code></summary>

```dax
VAR Den =
    CALCULATE(
        SUM(cohort_retention[cohort_size]),
        REMOVEFILTERS(cohort_retention[cohort_index]),
        cohort_retention[cohort_index] = 0
    )
VAR Num =
    CALCULATE(
        SUM(cohort_retention[active_customers]),
        REMOVEFILTERS(cohort_retention[cohort_index]),
        cohort_retention[cohort_index] IN {1,2,3}
    )
RETURN
DIVIDE(Num, Den) / 3
```

</details>

<details>
<summary><code>Churn M1 %</code></summary>

```dax
1 - [Retention M1 %]
```

</details>

### Basket & cross-sell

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
