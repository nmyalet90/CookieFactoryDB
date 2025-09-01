-- Use the database
USE CookieFactoryDB;
GO

-- 1. All customers
SELECT customer_id, customer_name, email, phone
FROM sales_Customers;

-- 2. Orders with total revenue
SELECT o.order_id, c.customer_name, o.order_date,
       SUM(od.quantity * od.price) AS order_total
FROM sales_Orders o
JOIN sales_Customers c ON o.customer_id = c.customer_id
JOIN sales_OrderDetails od ON od.order_id = o.order_id
GROUP BY o.order_id, c.customer_name, o.order_date;

-- 3. Top 5 customers by revenue
SELECT TOP 5 c.customer_name, SUM(od.quantity * od.price) AS revenue
FROM sales_Customers c
JOIN sales_Orders o ON c.customer_id = o.customer_id
JOIN sales_OrderDetails od ON od.order_id = o.order_id
GROUP BY c.customer_name
ORDER BY revenue DESC;