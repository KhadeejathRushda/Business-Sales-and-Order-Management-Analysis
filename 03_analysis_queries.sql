USE sales_analysis;

-- 1. Display all orders
SELECT * FROM orders;

-- 2. Total quantity sold
SELECT SUM(quantity) AS total_quantity_sold
FROM orders;

-- 3. Average order quantity
SELECT AVG(quantity) AS average_order_quantity
FROM orders;

-- 4. Minimum order quantity
SELECT MIN(quantity) AS minimum_order_quantity
FROM orders;

-- 5. Maximum order quantity
SELECT MAX(quantity) AS maximum_order_quantity
FROM orders;

-- 6. Total quantity by order status
SELECT order_status,
       SUM(quantity) AS total_quantity
FROM orders
GROUP BY order_status;

-- 7. Customers grouped by city
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 1;

-- 8. Display order details with customer and product names
SELECT
    orders.order_id,
    customers.customer_name,
    products.product_name,
    orders.quantity,
    orders.order_status
FROM orders
INNER JOIN customers
    ON orders.customer_id = customers.customer_id
INNER JOIN products
    ON orders.product_id = products.product_id;

-- 9. Display all customers and their orders
SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.order_status
FROM customers
LEFT JOIN orders
    ON customers.customer_id = orders.customer_id;

-- 10. Display all orders using RIGHT JOIN
SELECT
    customers.customer_name,
    orders.order_id
FROM customers
RIGHT JOIN orders
    ON customers.customer_id = orders.customer_id;

-- 11. Find customers without orders
SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id
FROM customers
LEFT JOIN orders
    ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;

-- 12. Calculate total delivered revenue
SELECT
    SUM(products.price * orders.quantity) AS total_revenue
FROM orders
INNER JOIN products
    ON orders.product_id = products.product_id
WHERE orders.order_status = 'Delivered';

-- 13. Best-selling products by quantity
SELECT
    products.product_name,
    SUM(orders.quantity) AS total_units_sold
FROM products
INNER JOIN orders
    ON products.product_id = orders.product_id
WHERE orders.order_status = 'Delivered'
GROUP BY products.product_name
ORDER BY total_units_sold DESC;
-- 14. Customer spending analysis
SELECT
    customers.customer_name,
    SUM(products.price * orders.quantity) AS total_spending
FROM customers
INNER JOIN orders
    ON customers.customer_id = orders.customer_id
INNER JOIN products
    ON orders.product_id = products.product_id
WHERE orders.order_status = 'Delivered'
GROUP BY customers.customer_name
ORDER BY total_spending DESC;

-- 15. View orders placed by a particular customer
SELECT
    customers.customer_name,
    orders.order_id,
    products.product_name,
    orders.quantity,
    orders.order_date,
    orders.order_status
FROM customers
INNER JOIN orders
    ON customers.customer_id = orders.customer_id
INNER JOIN products
    ON orders.product_id = products.product_id
WHERE customers.customer_name = 'Anjali';

-- 16. Monthly delivered revenue
SELECT
    MONTH(orders.order_date) AS sales_month,
    SUM(products.price * orders.quantity) AS monthly_revenue
FROM orders
INNER JOIN products
    ON orders.product_id = products.product_id
WHERE orders.order_status = 'Delivered'
GROUP BY MONTH(orders.order_date)
ORDER BY sales_month;

-- 17. Order status distribution
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
