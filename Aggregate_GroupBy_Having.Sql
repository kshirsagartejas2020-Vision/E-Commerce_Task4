-- 1. Count number of customers in each city
SELECT city, COUNT(*) AS total_customers
FROM Customers
GROUP BY city;

-- 2. Total sales amount per customer
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;

-- 3. Average product price per category
SELECT category_id, AVG(price) AS avg_price
FROM Products
GROUP BY category_id;

-- 4. Number of orders by status
SELECT status, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY status;

-- 5. Customers with more than 1 order (using HAVING)
SELECT customer_id, COUNT(order_id) AS order_count
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;

-- 6. Highest order amount per customer
SELECT customer_id, MAX(total_amount) AS max_order
FROM Orders
GROUP BY customer_id;
