USE joins_in_sql;

/*
 Q1. All Order Details 🟢
Display the order ID, order date, order status and customer name for all orders, including guest orders that have no matching registered customer.

Tables — customers, orders
Expected output — 30 rows
 */
 SELECT * FROM customers;
SELECT * FROM orders;

SELECT o.order_id, o.order_date, o.order_status, c.customer_name
FROM customers AS c
RIGHT JOIN orders AS o
ON c.customer_id = o.customer_id;