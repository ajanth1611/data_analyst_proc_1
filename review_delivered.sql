with delivery_data as(
select 
order_id,
delay_in_delivery
from olist_cleaned
where order_status= 'delivered'
),
review_data AS (

    SELECT DISTINCT
        order_id,
        review_id,
        review_score

    FROM olist_cleaned

    WHERE review_score IS NOT NULL

)

SELECT

    CASE
        WHEN d.delay_in_delivery > 0
            THEN 'Late delivery'

        ELSE 'On-time or early delivery'
    END AS delivery_status,

    COUNT(DISTINCT r.order_id) AS reviewed_orders,

    ROUND(AVG(r.review_score), 2) AS average_rating

FROM delivery_data d

JOIN review_data r
    ON d.order_id = r.order_id

GROUP BY delivery_status;