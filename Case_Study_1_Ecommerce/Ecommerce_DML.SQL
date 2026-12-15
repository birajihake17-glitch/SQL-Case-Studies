USE ecommerce_case_study;

INSERT INTO Customers
(customer_name, email, phone, city, registration_date)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210', 'Mumbai', '2026-01-10'),
('Amit', 'amit@gmail.com', '9876543211', 'Pune', '2026-02-15'),
('Sneha', 'sneha@gmail.com', '9876543212', 'Sangola', '2026-03-20'),
('Priya', 'priya@gmail.com', '9876543213', 'Mumbai', '2026-04-05'),
('Akash', 'akash@gmail.com', '9876543214', 'Pune', '2026-05-12');

INSERT INTO Products
(product_name, category, price, stock_quantity)
VALUES
('Laptop', 'Electronics', 55000, 10),
('Mobile', 'Electronics', 15000, 20),
('Headphones', 'Accessories', 1200, 30),
('Keyboard', 'Accessories', 800, 25),
('Monitor', 'Electronics', 12000, 15);

INSERT INTO Orders
(customer_id, order_date, total_amount)
VALUES
(1, '2026-06-01', 56200),
(2, '2026-06-05', 15000),
(3, '2026-06-10', 2000),
(4, '2026-06-15', 12800),
(5, '2026-06-20', 55000);

INSERT INTO Order_Items
(order_id, product_id, quantity, price)
VALUES
(1, 1, 1, 55000),
(1, 3, 1, 1200),
(2, 2, 1, 15000),
(3, 3, 1, 1200),
(4, 5, 1, 12000),
(5, 1, 1, 55000);

INSERT INTO Payments
(order_id, payment_date, amount, payment_method)
VALUES
(1, '2026-06-01', 56200, 'UPI'),
(2, '2026-06-05', 15000, 'Cash'),
(3, '2026-06-10', 2000, 'Card'),
(4, '2026-06-15', 12800, 'UPI'),
(5, '2026-06-20', 55000, 'Card');