USE ecommerce_case_study;

-- Q1. Display all customers
SELECT * FROM Customers;

-- Q2. Display all products
SELECT * FROM Products;

-- Q3. Find customers from Mumbai
SELECT * FROM Customers
WHERE city = 'Mumbai';

-- Q4. Find products with price greater than 1000
SELECT * FROM Products
WHERE price > 1000;

-- Q5. Display products in descending order of price
SELECT * FROM Products
ORDER BY price DESC;

-- Q6. Count total customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- Q7. Find average product price
SELECT AVG(price) AS Average_Price
FROM Products;

-- Q8. Find the most expensive product
SELECT *
FROM Products
WHERE price = (SELECT MAX(price) FROM Products);

-- Q9. Display customer names and order IDs
SELECT c.customer_name, o.order_id
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- Q10. Calculate total sales
SELECT SUM(total_amount) AS Total_Sales
FROM Orders;