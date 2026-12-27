WITH product_metrics AS (

    SELECT
        product_id,

        COUNT(*) AS items_sold,

        SUM(price) AS revenue,

        AVG(price) AS average_price

    FROM olist_cleaned

    GROUP BY product_id

),

benchmarks AS (

    SELECT
        AVG(items_sold) AS average_items_sold,
        AVG(revenue) AS average_revenue

    FROM product_metrics

)

SELECT
    p.product_id,
    p.items_sold,

    ROUND(p.revenue, 2) AS revenue,

    ROUND(p.average_price, 2) AS average_price

FROM product_metrics p

CROSS JOIN benchmarks b

WHERE p.items_sold > b.average_items_sold
  AND p.revenue < b.average_revenue

ORDER BY p.items_sold DESC;