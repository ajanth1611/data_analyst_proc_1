WITH customer_orders AS (
    SELECT
        customer_unique_id,
        COUNT(DISTINCT order_id) AS total_orders
    FROM olist_cleaned
    GROUP BY customer_unique_id
)
SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-time customer'
        WHEN total_orders BETWEEN 2 AND 3 THEN 'Repeat customer'
        ELSE 'Loyal customer'
    END AS customer_segment,
    COUNT(*) AS customer_count
FROM customer_orders
GROUP BY
    CASE
        WHEN total_orders = 1 THEN 'One-time customer'
        WHEN total_orders BETWEEN 2 AND 3 THEN 'Repeat customer'
        ELSE 'Loyal customer'
    END
ORDER BY customer_count DESC;