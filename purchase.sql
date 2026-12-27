WITH customer_history AS (

    SELECT DISTINCT
        customer_unique_id,
        order_id,
        order_purchase_timestamp

    FROM olist_cleaned

),

customer_timeline AS (

    SELECT

        customer_unique_id,
        order_id,
        order_purchase_timestamp,

        ROW_NUMBER() OVER (
            PARTITION BY customer_unique_id
            ORDER BY order_purchase_timestamp
        ) AS first_order_rank,

        ROW_NUMBER() OVER (
            PARTITION BY customer_unique_id
            ORDER BY order_purchase_timestamp DESC
        ) AS latest_order_rank,

        LAG(order_purchase_timestamp) OVER (
            PARTITION BY customer_unique_id
            ORDER BY order_purchase_timestamp
        ) AS previous_order_date

    FROM customer_history

)

SELECT

    customer_unique_id,

    order_id,

    order_purchase_timestamp,

    previous_order_date,

    order_purchase_timestamp::date
        - previous_order_date::date AS days_between_orders,

    CASE

        WHEN previous_order_date IS NULL
            THEN 'First purchase'

        WHEN order_purchase_timestamp::date
             - previous_order_date::date > 90
            THEN 'Returned after 90+ days'

        ELSE 'Regular repeat purchase'

    END AS customer_activity

FROM customer_timeline

WHERE latest_order_rank = 1

ORDER BY days_between_orders DESC NULLS LAST;