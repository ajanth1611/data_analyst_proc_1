WITH product_revenue AS (
    SELECT
        product_id,
        SUM(price) AS revenue
    FROM olist_cleaned
    GROUP BY product_id
),
ranked_products AS (
    SELECT
        product_id,
        revenue,
        SUM(revenue) OVER () AS total_revenue,
        SUM(revenue) OVER (
            ORDER BY revenue DESC, product_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_revenue,
        ROW_NUMBER() OVER (
            ORDER BY revenue DESC, product_id
        ) AS product_rank,
        COUNT(*) OVER () AS total_products
    FROM product_revenue
)
SELECT
    product_id,
    ROUND(revenue, 2) AS revenue,
    product_rank,
    ROUND(
        100.0 * cumulative_revenue / NULLIF(total_revenue, 0),
        2
    ) AS cumulative_revenue_percentage
FROM ranked_products
WHERE product_rank <= CEIL(total_products * 0.20)
ORDER BY product_rank;