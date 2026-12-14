CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE IF NOT EXISTS raw.orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    customer_name TEXT NOT NULL,
    product_id INT NOT NULL,
    product_name TEXT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    order_date DATE NOT NULL
);

INSERT INTO raw.orders (
    order_id, customer_id, customer_name, product_id, product_name, quantity, unit_price, order_date
) VALUES
    (1001, 1, 'Alice Martin', 10, 'Mechanical Keyboard', 1, 120.00, '2026-10-01'),
    (1002, 2, 'Karim Benali', 11, 'USB-C Hub', 2, 45.00, '2026-10-02'),
    (1003, 1, 'Alice Martin', 12, '27-inch Monitor', 1, 320.00, '2026-10-03')
ON CONFLICT (order_id) DO NOTHING;
