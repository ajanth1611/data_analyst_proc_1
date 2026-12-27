WITH order_customer AS (

    SELECT DISTINCT
        order_id,
        customer_state

    FROM olist_cleaned

),

order_revenue AS (

    SELECT
        order_id,
        SUM(price) AS revenue

    FROM olist_cleaned

    GROUP BY order_id

),

state_performance AS (

    SELECT
        c.customer_state,

        COUNT(DISTINCT c.order_id) AS total_orders,

        SUM(r.revenue) AS total_revenue

    FROM order_customer c

    JOIN order_revenue r
        ON c.order_id = r.order_id

    GROUP BY c.customer_state

)

SELECT

    customer_state,

    total_orders,

    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        total_revenue / NULLIF(total_orders, 0),
        2
    ) AS average_order_value,

    RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank

FROM state_performance

ORDER BY revenue_rank;