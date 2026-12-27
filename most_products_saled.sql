WITH category_revenue AS (
    SELECT
        product_category_name,
        SUM(price) AS revenue
    FROM olist_cleaned
    GROUP BY product_category_name
)
SELECT
    product_category_name,
    ROUND(revenue, 2) AS revenue,
    DENSE_RANK() OVER (
        ORDER BY revenue DESC
    ) AS category_rank,
    ROUND(
        100.0 * revenue / SUM(revenue) OVER (),
        2
    ) AS revenue_contribution_percentage
FROM category_revenue
ORDER BY category_rank;