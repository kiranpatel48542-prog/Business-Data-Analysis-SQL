
USE business_analysis;

-- Count total customers
SELECT COUNT(*) AS Total_Customers
FROM customers;

-- Count total products
SELECT COUNT(*) AS Total_Products
FROM products;

-- Average product price
SELECT AVG(price) AS Average_Price
FROM products;

-- Highest product price
SELECT MAX(price) AS Highest_Price
FROM products;

-- Lowest product price
SELECT MIN(price) AS Lowest_Price
FROM products;

-- Calculate total revenue
SELECT SUM(p.price * oi.quantity) AS Total_Revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

-- Category-wise revenue
SELECT p.category,
SUM(p.price * oi.quantity) AS Category_Revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.category;
