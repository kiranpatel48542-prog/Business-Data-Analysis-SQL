
USE business_analysis;

-- Display all customers
SELECT * FROM customers;

-- Display customer names and cities
SELECT customer_name, city FROM customers;

-- Find customers from Mumbai
SELECT * FROM customers
WHERE city = 'Mumbai';

-- Find products costing more than 5000
SELECT * FROM products
WHERE price > 5000;

-- Sort products by price
SELECT * FROM products
ORDER BY price DESC;

-- Display top 3 expensive products
SELECT * FROM products
ORDER BY price DESC
LIMIT 3;
