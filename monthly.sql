WITH monthly_sales AS (

    SELECT
        purchase_year,
        purchase_month,
        SUM(price) AS revenue

    FROM olist_cleaned
_
    GROUP BY
        purchase_year,
        purchase_month

),

revenue_comparison AS (

    SELECT
        *,

        LAG(revenue) OVER (
            ORDER BY purchase_year, purchase_month
        ) AS previous_revenue

    FROM monthly_sales

)

SELECT

    purchase_year,
    purchase_month,

    ROUND(revenue, 2) AS current_revenue,

    ROUND(previous_revenue, 2) AS previous_revenue,

    ROUND(
        100.0 * (revenue - previous_revenue)
        / NULLIF(previous_revenue, 0),
        2
    ) AS growth_percentage,

    CASE

        WHEN revenue < previous_revenue * 0.90
            THEN 'Critical revenue decline'

        WHEN revenue < previous_revenue
            THEN 'Revenue declined'

        ELSE 'Stable or growing'

    END AS business_alert

FROM revenue_comparison

WHERE previous_revenue IS NOT NULL

ORDER BY purchase_year, purchase_month;