WITH seller_revenue AS (

    SELECT
        seller_id,
        SUM(price) AS revenue,
        COUNT(DISTINCT order_id) AS total_orders

    FROM olist_cleaned

    GROUP BY seller_id

),

seller_ratings AS (

    SELECT
        seller_id,
        AVG(review_score) AS average_rating

    FROM (
        SELECT DISTINCT
            seller_id,
            order_id,
            review_id,
            review_score
        FROM olist_cleaned
        WHERE review_score IS NOT NULL
    ) r

    GROUP BY seller_id

)

SELECT
    s.seller_id,

    ROUND(s.revenue, 2) AS revenue,

    s.total_orders,

    ROUND(r.average_rating, 2) AS average_rating

FROM seller_revenue s

JOIN seller_ratings r
    ON s.seller_id = r.seller_id

WHERE s.revenue > (
    SELECT AVG(revenue)
    FROM seller_revenue
)

AND r.average_rating < 3.5

ORDER BY s.revenue DESC;