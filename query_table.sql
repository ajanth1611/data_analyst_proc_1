CREATE TABLE olist_cleaned (

    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),

    shipping_limit_date DATE,
    price NUMERIC(12,2),
    freight_value NUMERIC(12,2),

    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp DATE,
    order_approved_at DATE,
    order_delivered_carrier_date DATE,
    order_delivered_customer_date DATE,
    order_estimated_delivery_date DATE,

    customer_unique_id VARCHAR(50),
    customer_city VARCHAR(100),
    customer_state VARCHAR(10),

    payment_sequential NUMERIC(12,4),
    payment_type VARCHAR(50),
    payment_installments NUMERIC(12,4),
    payment_value NUMERIC(12,2),

    review_id VARCHAR(50),
    review_score NUMERIC(8,4),

    product_category_name VARCHAR(150),
    seller_city VARCHAR(100),
    seller_state VARCHAR(10),

    approval_date_missing INT,
    total_item_value NUMERIC(12,2),
    approval_time INT,
    delivery_time NUMERIC(12,2),
    estimation_time_of_delivery INT,
    delay_in_delivery NUMERIC(12,2),

    purchase_year INT,
    purchase_month INT,
    purchase_day INT,
    purchase_hour INT,
    purchase_weekday VARCHAR(20)
);