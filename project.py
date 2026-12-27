import pandas as pd
from pathlib import Path

data_dir = Path(__file__).resolve().parent
customers = pd.read_csv(data_dir / "olist_customers_dataset.csv")
locations = pd.read_csv(data_dir / "olist_geolocation_dataset.csv")
orders_items = pd.read_csv(data_dir / "olist_order_items_dataset.csv")
payments = pd.read_csv(data_dir / "olist_order_payments_dataset.csv")
reviews = pd.read_csv(data_dir / "olist_order_reviews_dataset.csv")
orders = pd.read_csv(data_dir / "olist_orders_dataset.csv")
products = pd.read_csv(data_dir / "olist_products_dataset.csv")
sellers = pd.read_csv(data_dir / "olist_sellers_dataset.csv")
product_category = pd.read_csv(data_dir / "product_category_name_translation.csv")
print("customers",customers.shape[0])
print("locations",locations.shape[0])
print("orders_items",orders_items.shape[0])
print("payments",payments.shape[0])
print("reviews",reviews.shape[0])
print("orders",orders.shape[0])
print("products",products.shape[0])
print("sellers",sellers.shape[0])
print("product_category",product_category.shape[0])


df = (
    orders_items
    .merge(
        orders[
            [
                "order_id",
                "customer_id",
                "order_status",
                "order_purchase_timestamp",
                "order_approved_at",
                "order_delivered_carrier_date",
                "order_delivered_customer_date",
                "order_estimated_delivery_date",
            ]
        ],
        on="order_id",
        how="left",
    )
    .merge(
        customers[
            ["customer_id", "customer_unique_id", "customer_city", "customer_state"]
        ],
        on="customer_id",
        how="left",
    )
    .merge(
        payments[
            [
                "order_id",
                "payment_sequential",
                "payment_type",
                "payment_installments",
                "payment_value",
            ]
        ],
        on="order_id",
        how="left",
    )
    .merge(
        reviews[["order_id", "review_id", "review_score"]],
        on="order_id",
        how="left",
    )
    .merge(
        products[["product_id", "product_category_name"]],
        on="product_id",
        how="left",
    )
    .merge(
        sellers[["seller_id", "seller_city", "seller_state"]],
        on="seller_id",
        how="left",
    )
    .merge(
        product_category,
        on="product_category_name",
        how="left",
    )
)

print("df", df.head(5))
print(df.isnull().sum())
df.to_csv(data_dir / "olist_full_dataset.csv", index=False)