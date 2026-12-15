-- E-Commerce Case Study Assignment

CREATE DATABASE ecommerce_case_study;

USE ecommerce_case_study;

-- Check Database
SHOW DATABASES;

-- Select Current Database
SELECT DATABASE();

USE ecommerce_case_study;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    registration_date DATE
);

-- Check Table
DESC Customers;

USE ecommerce_case_study;

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT
);

-- Check Table
DESC Products;

show tables;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

show tables;

DESC Orders;
DESC order_items;
USE ecommerce_case_study;

DESC Customers;
DESC Products;
DESC Orders;
DESC Order_Items;
DESC Payments;

SHOW TABLES;
desc customers;
desc products;

-- INSERT - Customers data
INSERT INTO Customers
(customer_name, email, phone, city, registration_date)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210', 'Mumbai', '2026-01-10'),
('Amit', 'amit@gmail.com', '9876543211', 'Pune', '2026-02-15'),
('Sneha', 'sneha@gmail.com', '9876543212', 'Sangola', '2026-03-20'),
('Priya', 'priya@gmail.com', '9876543213', 'Mumbai', '2026-04-05'),
('Akash', 'akash@gmail.com', '9876543214', 'Pune', '2026-05-12');

-- INSERT - Products data
INSERT INTO Products
(product_name, category, price, stock_quantity)
VALUES
('Laptop', 'Electronics', 55000, 10),
('Mobile', 'Electronics', 15000, 20),
('Headphones', 'Accessories', 1200, 30),
('Keyboard', 'Accessories', 800, 25),
('Monitor', 'Electronics', 12000, 15);

select * from customers;
select * from products;

DESC Orders;
DESC Order_items;
DESC Payments;

-- DML CODE

USE ecommerce_case_study;

-- ORDERS
INSERT INTO Orders
(customer_id, order_date, total_amount)
VALUES
(1, '2026-06-01', 56200),
(2, '2026-06-05', 15000),
(3, '2026-06-10', 2000),
(4, '2026-06-15', 12800),
(5, '2026-06-20', 55000);

-- ORDER ITEMS
INSERT INTO Order_Items
(order_id, product_id, quantity, price)
VALUES
(1, 1, 1, 55000),
(1, 3, 1, 1200),
(2, 2, 1, 15000),
(3, 3, 1, 1200),
(4, 5, 1, 12000),
(5, 1, 1, 55000);

-- PAYMENTS
INSERT INTO Payments
(order_id, payment_date, amount, payment_method)
VALUES
(1, '2026-06-01', 56200, 'UPI'),
(2, '2026-06-05', 15000, 'Cash'),
(3, '2026-06-10', 2000, 'Card'),
(4, '2026-06-15', 12800, 'UPI'),
(5, '2026-06-20', 55000, 'Card');

select * from orders;
select * from order_items;
select * from payments;

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;


-- QUESTIONS 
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