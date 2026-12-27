WITH delivery_data AS (

    SELECT DISTINCT
        order_id,
        delay_in_delivery

    FROM olist_cleaned

    WHERE order_status = 'delivered'

)

SELECT

    COUNT(*) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE delay_in_delivery > 0
    ) AS late_orders,

    COUNT(*) FILTER (
        WHERE delay_in_delivery <= 0
    ) AS on_time_or_early_orders,

    ROUND(
        100.0 *
        COUNT(*) FILTER (
            WHERE delay_in_delivery > 0
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_percentage

FROM delivery_data;