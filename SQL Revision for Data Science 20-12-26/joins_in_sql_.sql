-- JOINS in SQL
USE revision_of_sql;
/*
 1. INNER JOIN
Q1. Basic
Display the customer name, city, order ID, product name and order amount for all customers who have placed orders.

Q2. Intermediate
Find customers whose total spending on delivered orders exceeds ₹1,000. Display their customer name and total spending in descending order.
 */

-- Display the customer name, city, order ID, product name and order amount for all customers who have placed orders.
SELECT * FROM orders;
SELECT * FROM customers;

SELECT c1.customer_name, c1.city, o1.order_id, o1.product_name, o1.amount_inr AS 'order amount'
FROM customers AS c1
JOIN orders AS o1
ON c1.customer_id = o1.customer_id;

-- Find customers whose total spending on delivered orders exceeds ₹1,000. Display their customer name and total spending in descending order.
SELECT c1.customer_name, o1.amount_inr AS 'total_spending'
FROM customers AS c1
JOIN orders AS o1
ON c1.customer_id = o1.customer_id
WHERE o1.amount_inr >= 1000
ORDER BY amount_inr DESC;
