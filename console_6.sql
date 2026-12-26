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


/*
 Q2. Total Quantity Ordered per Product 🟡
Display the product ID, product name and total quantity ordered for every product.
- Include products that have never been ordered.
- Display zero for products without orders.
- Arrange the results from highest to lowest quantity.
Tables — order_items, products
Expected output — 15 rows
 */

 SELECT * FROM order_items;
 SELECT * FROM products;

SELECT p.product_id, p.product_name, COALESCE(SUM(o.quantity), 0) AS total_quantity
FROM order_items AS o
RIGHT JOIN products AS p
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC;

/*
 Q3. Delivered and Cancelled Orders 🟢
Write two separate SELECT queries to retrieve the customer IDs of registered customers who have:
- At least one delivered order.
- At least one cancelled order.
Combine both results using UNION and remove duplicate customer IDs.

Table — orders
Expected output — 16 rows
 */
 SELECT DISTINCT * FROM orders;

 SELECT customer_id
 FROM orders
 WHERE customer_type = "Registered" AND order_status = "Delivered"
 UNION
 SELECT customer_id
 FROM orders
 WHERE customer_type = "Registered" AND order_status = "Cancelled";

/*
 Q4. Products Ordered in Different Months 🟡
Find the unique product IDs of products ordered during October 2026 or November 2026.
- Write a separate SELECT query for each month.
- Include all order statuses.
- Remove duplicate product IDs.
Tables — orders, order_items
Expected output — 12 rows
 */

SELECT * FROM orders;
SELECT * FROM order_items;

SELECT oi.product_id
FROM orders AS o
JOIN order_items AS oi
ON o.order_id = oi.order_id
WHERE MONTHNAME(o.order_date) = 'October'
AND YEAR(o.order_date) = 2026

UNION

SELECT oi.product_id
FROM orders AS o
JOIN order_items AS oi
ON o.order_id = oi.order_id
WHERE MONTHNAME(o.order_date) = 'November'
AND YEAR(o.order_date) = 2026;

/*
 Q5. Customer Order History 🟢
Retrieve the customer IDs of registered customers who have delivered orders and cancelled orders using two separate SELECT queries.
- Combine both results using UNION ALL.
- Retain duplicate customer IDs.
- Display only the customer ID.
Table — orders
Expected output — 23 rows
 */

 SELECT customer_id
 FROM orders
 WHERE customer_type = "Registered" AND order_status = "Delivered"
 UNION ALL
 SELECT customer_id
 FROM orders
 WHERE customer_type = "Registered" AND order_status = "Cancelled";


/*
 Q6. Monthly Product Order History 🟡
Display the product IDs of all order items recorded during October 2026 and November 2026.
- Write a separate SELECT query for each month.
- Include all order statuses.
- Retain repeated product IDs.
Tables — orders, order_items
Expected output — 53 rows
 */

 SELECT oi.product_id
FROM orders AS o
JOIN order_items AS oi
ON o.order_id = oi.order_id
WHERE MONTHNAME(o.order_date) = 'October'
AND YEAR(o.order_date) = 2026

UNION ALL

SELECT oi.product_id
FROM orders AS o
JOIN order_items AS oi
ON o.order_id = oi.order_id
WHERE MONTHNAME(o.order_date) = 'November'
AND YEAR(o.order_date) = 2026;

/*
 Q9. All Customer and Product Combinations 🟢
Generate every possible combination of customers and products.

Display the customer name and product name.

Tables — customers, products
Expected output — 300 rows
 */
 SELECT * FROM products;
SELECT * FROM customers;

SELECT c.customer_name, p.product_name
FROM customers AS c
CROSS JOIN products AS p;

/*
 Q10. Seed Recommendations for Pune Customers 🟡
Generate every possible combination of customers living in Pune and products belonging to the 'Seeds' category.

Display:
- Customer name
- City
- Product name
- Category
Tables — customers, products
Expected output — 16 rows
 */

SELECT c.customer_name, c.city, p.product_name, p.category
FROM customers c
CROSS JOIN products p
WHERE c.city = "Pune" AND p.category = "Seeds";