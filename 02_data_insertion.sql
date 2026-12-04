USE sales_analysis;

-- 1. Insert Customer Records

INSERT INTO customers
(customer_id, customer_name, email, city, registration_date)
VALUES
(1, 'Anjali', 'anjali@gmail.com', 'Kozhikode', '2026-01-10'),
(2, 'Rahul', 'rahul@gmail.com', 'Kannur', '2026-01-15'),
(3, 'Amina', 'amina@gmail.com', 'Mangalore', '2026-02-05'),
(4, 'Arjun', 'arjun@gmail.com', 'Kochi', '2026-02-12'),
(5, 'Sneha', 'sneha@gmail.com', 'Thrissur', '2026-03-01'),
(6, 'Fathima', 'fathima@gmail.com', 'Kozhikode', '2026-03-08'),
(7, 'Vishnu', 'vishnu@gmail.com', 'Kannur', '2026-03-15'),
(8, 'Meera', 'meera@gmail.com', 'Kochi', '2026-04-02'),
(9, 'Nikhil', 'nikhil@gmail.com', 'Mangalore', '2026-04-10'),
(10, 'Sara', 'sara@gmail.com', 'Thrissur', '2026-04-18'),
(11, 'Diya', 'diya11@example.com', 'Kasaragod', '2026-04-15'),
(12, 'Akhil', 'akhil12@example.com', 'Palakkad', '2026-04-20');

-- 2. Insert Product Records

INSERT INTO products
(product_id, product_name, category, price, stock)
VALUES
(1, 'Laptop', 'Electronics', 55000.00, 15),
(2, 'Smartphone', 'Electronics', 25000.00, 30),
(3, 'Headphones', 'Electronics', 1500.00, 50),
(4, 'Office Chair', 'Furniture', 7500.00, 20),
(5, 'Study Table', 'Furniture', 6000.00, 12),
(6, 'Notebook', 'Stationery', 100.00, 200),
(7, 'Pen Set', 'Stationery', 250.00, 150),
(8, 'Backpack', 'Accessories', 1200.00, 40),
(9, 'Water Bottle', 'Accessories', 500.00, 60),
(10, 'Keyboard', 'Electronics', 1800.00, 35);

-- 3. Insert Order Records

INSERT INTO orders
(order_id, customer_id, product_id, quantity, order_date, order_status)
VALUES
(1, 1, 1, 1, '2026-01-12', 'Delivered'),
(2, 2, 3, 2, '2026-01-16', 'Delivered'),
(3, 3, 2, 1, '2026-01-20', 'Delivered'),
(4, 4, 4, 1, '2026-02-03', 'Delivered'),
(5, 5, 6, 5, '2026-02-08', 'Delivered'),
(6, 1, 3, 1, '2026-02-15', 'Delivered'),
(7, 6, 5, 1, '2026-02-20', 'Shipped'),
(8, 7, 7, 3, '2026-03-02', 'Delivered'),
(9, 8, 8, 1, '2026-03-05', 'Delivered'),
(10, 9, 10, 2, '2026-03-10', 'Delivered'),
(11, 2, 1, 1, '2026-03-15', 'Delivered'),
(12, 10, 9, 2, '2026-03-20', 'Pending'),
(13, 3, 3, 2, '2026-03-25', 'Delivered'),
(14, 4, 2, 1, '2026-04-02', 'Delivered'),
(15, 5, 5, 2, '2026-04-05', 'Delivered'),
(16, 6, 1, 1, '2026-04-10', 'Shipped'),
(17, 7, 8, 2, '2026-04-12', 'Delivered'),
(18, 8, 6, 10, '2026-04-15', 'Delivered'),
(19, 9, 4, 1, '2026-04-20', 'Cancelled'),
(20, 10, 10, 1, '2026-04-25', 'Delivered');