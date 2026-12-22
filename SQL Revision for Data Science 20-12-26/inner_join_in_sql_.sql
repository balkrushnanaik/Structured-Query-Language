CREATE DATABASE Joins_in_SQL;
USE Joins_in_SQL;

SELECT * FROM products;

-- INNER JOIN --

/*
 SQL INNER JOIN – Practice Questions
🟢 Basic Level
Q1. Customer Order Details
Display the customer name, order ID, order date and order status of all registered customers who have placed orders.

Tables: farm_customers, farm_orders
Q2. Delivered Orders from Pune
Display the customer name, order ID and order date of customers who live in Pune and whose order status is 'Delivered'.

Tables: farm_customers, farm_orders
Q3. Product Purchase Details
Display the order ID, product name, quantity, unit price and total amount for each order item.

Calculate the total amount using quantity × unit_price_inr.

Tables: farm_order_items, farm_products
🟡 Intermediate Level
Q4. Total Order Value
Display the customer name, order ID and total order amount for each delivered order placed by a registered customer.

Tables: farm_customers, farm_orders, farm_order_items
Q5. Customer Spending on Seeds
Find the total amount spent by each registered customer on products belonging to the 'Seeds' category. Consider only delivered orders and arrange the results from highest to lowest spending.

Tables: All four tables.
 */

    SELECT * FROM customers;
    SELECT * FROM orders;
/*
Q1. Customer Order Details
Display the customer name, order ID, order date and order status of all registered customers who have placed orders.
 */

SELECT c.customer_name, o.order_id, o.order_date, o.order_status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;


/*
 Tables: farm_customers, farm_orders
Q2. Delivered Orders from Pune
Display the customer name, order ID and order date of customers who live in Pune and whose order status is 'Delivered'.
 */

SELECT c.customer_name, o.order_id, order_date
FROM customers AS c
JOIN orders AS o
ON c.customer_id = o.customer_id
WHERE c.city = 'Pune' AND o.order_status = 'Delivered';


/*
 Tables: farm_customers, farm_orders
Q3. Product Purchase Details
Display the order ID, product name, quantity, unit price and total amount for each order item.

Calculate the total amount using quantity × unit_price_inr.
 */
SELECT * FROM orders;
 SELECT * FROM products;
SELECT * FROM order_items;
SELECT * FROM customers;

 SELECT o1.order_id, p1.product_name, o1.quantity, o1.unit_price_inr, o1.quantity * o1.unit_price_inr AS 'total amount'
 FROM products AS p1
 JOIN order_items AS o1
 ON p1.product_id = o1.product_id;


/*
 Q4. Total Order Value
Display the customer name, order ID and total order amount for each delivered order placed by a registered customer.

 */
 SELECT c1.customer_name, o1.order_id, SUM(i1.quantity * i1.unit_price_inr) AS 'Total order amount'
 FROM customers AS c1
 JOIN orders AS o1
 ON c1.customer_id = o1.customer_id
 JOIN order_items AS i1
 ON o1.order_id = i1.order_id
 WHERE o1.customer_type = 'Registered' AND o1.order_status = 'Delivered'
 GROUP BY  c1.customer_name, o1.order_id;


/*
 Tables: farm_customers, farm_orders, farm_order_items
Q5. Customer Spending on Seeds
Find the total amount spent by each registered customer on products belonging to the 'Seeds' category. Consider only delivered orders and arrange the results from highest to lowest spending.

 */

 SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_items;

SELECT c1.customer_name, SUM(i1.quantity * i1.unit_price_inr) AS total_amount
FROM customers AS c1
JOIN orders AS o1
ON c1.customer_id = o1.customer_id
JOIN order_items AS i1
ON o1.order_id = i1.order_id
JOIN products AS p1
ON i1.product_id = p1.product_id
WHERE o1.customer_type = 'Registered' AND p1.category = 'Seeds' AND o1.order_status = 'Delivered'
GROUP BY c1.customer_id, c1.customer_name
ORDER BY total_amount DESC;
