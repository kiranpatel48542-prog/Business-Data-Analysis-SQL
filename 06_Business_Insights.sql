
USE business_analysis;

-- 1. Total business revenue
SELECT
    SUM(p.price * oi.quantity) AS Total_Revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

-- 2. Best-selling product
SELECT
    p.product_name,
    SUM(oi.quantity) AS Total_Sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Total_Sold DESC
LIMIT 1;

-- 3. City-wise revenue
SELECT
    c.city,
    SUM(p.price * oi.quantity) AS Total_Revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.city
ORDER BY Total_Revenue DESC;

-- 4. Category-wise revenue
SELECT
    p.category,
    SUM(p.price * oi.quantity) AS Category_Revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY Category_Revenue DESC;

-- 5. Total orders
SELECT
    COUNT(*) AS Total_Orders
FROM orders;
