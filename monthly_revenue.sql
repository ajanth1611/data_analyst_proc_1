WITH monthly_revenue AS (

    SELECT
        purchase_year,
        purchase_month,
        SUM(price) AS revenue

    FROM olist_cleaned

    GROUP BY
        purchase_year,
        purchase_month

),

revenue_comparison AS (

    SELECT
        purchase_year,
        purchase_month,
        revenue,

        LAG(revenue) OVER (
            ORDER BY purchase_year, purchase_month
        ) AS previous_month_revenue

    FROM monthly_revenue

)

SELECT
    purchase_year,
    purchase_month,

    ROUND(revenue, 2) AS current_revenue,

    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,

    ROUND(
        100.0 * (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage

FROM revenue_comparison

ORDER BY
    purchase_year,
    purchase_month;