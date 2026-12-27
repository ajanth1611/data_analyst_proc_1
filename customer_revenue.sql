WITH customer_revenue AS (
    SELECT
        c.customer_unique_id,
        SUM(i.price) AS lifetime_revenue,
        COUNT(DISTINCT i.order_id) AS total_orders
    FROM (
        SELECT DISTINCT
            order_id,
            customer_id
    GROUP BY scustomer_id
)
SELECT
    customer_unique_id,
    total_orders,
    ROUND(lifetime_revenue, 2) AS lifetime_revenue,
    ROUND(
        lifetime_revenue / NULLIF(total_orders, 0),
        2
    ) AS average_revenue_per_order,
    DENSE_RANK() OVER (
        ORDER BY lifetime_revenue DESC
    ) AS customer_value_rank
FROM customer_revenue
ORDER BY customer_value_rank
LIMIT 20;