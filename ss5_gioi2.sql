CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10,2)
);

SELECT 
    c.customer_name AS "Tên khách hàng",
    o.order_date AS "Ngày đặt hàng",
    o.total_amount AS "Tổng tiền"
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

SELECT
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_order_value,
    MAX(total_amount) AS max_order,
    MIN(total_amount) AS min_order,
    COUNT(order_id) AS order_count
FROM orders;

SELECT 
    c.city,
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 10000;

SELECT 
    c.customer_name,
    o.order_date,
    oi.product_name,
    oi.quantity,
    oi.price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id;

SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING SUM(o.total_amount) = (
    SELECT MAX(total_revenue)
    FROM (
        SELECT SUM(o2.total_amount) AS total_revenue
        FROM orders o2
        GROUP BY o2.customer_id
    ) AS subquery
);

SELECT city FROM customers
UNION
SELECT c.city
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

SELECT city FROM customers
INTERSECT
SELECT c.city
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;
