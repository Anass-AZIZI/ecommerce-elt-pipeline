CREATE TABLE IF NOT EXISTS analytics.dim_customers AS
SELECT DISTINCT
    customer_id,
    customer_name
FROM raw.orders;

CREATE TABLE IF NOT EXISTS analytics.dim_products AS
SELECT DISTINCT
    product_id,
    product_name,
    unit_price
FROM raw.orders;

CREATE TABLE IF NOT EXISTS analytics.fct_orders AS
SELECT
    order_id,
    customer_id,
    product_id,
    quantity,
    unit_price,
    quantity * unit_price AS total_amount,
    order_date
FROM raw.orders;
