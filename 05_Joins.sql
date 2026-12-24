
USE business_analysis;

-- 1. Customer orders
SELECT
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- 2. Complete order details
SELECT
    c.customer_name,
    p.product_name,
    oi.quantity,
    p.price,
    (oi.quantity * p.price) AS Total_Amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id;

-- 3. Customer-wise total spending
SELECT
    c.customer_name,
    SUM(p.price * oi.quantity) AS Total_Spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Spending DESC;

-- 4. Best-selling products
SELECT
    p.product_name,
    SUM(oi.quantity) AS Total_Quantity_Sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Total_Quantity_Sold DESC;
