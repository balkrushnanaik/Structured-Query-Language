/*
 LEFT JOIN Practice Questions
Use your existing four tables.
🟢 Basic Level
Q1. All Customers and Their Orders
Display customer ID, customer name, city, order ID, order date and order status for all customers, including those who have never placed an order.

Tables — customers, orders

Expected output — 31 rows
Q2. Customers Without Orders
Find the customer ID, customer name and city of customers who have never placed an order.

Tables — customers, orders

Expected output — 4 rows
Q3. Products Never Ordered
Display the product ID, product name and category of all products that have never been ordered.

Tables — products, order_items

Expected output — 3 rows
🟡 Intermediate Level
Q4. Total Orders per Customer
Display the customer ID, customer name and total number of orders placed by each customer, including customers who have never placed an order.
- Display zero for customers without orders.
- Arrange the results from highest to lowest order count.
Tables — customers, orders

Expected output — 20 rows
Q5. Total Spending on Seeds
Display the customer ID, customer name and total amount spent by every registered customer on products belonging to the 'Seeds' category.
- Consider only delivered orders.
- Include customers who have never purchased seeds.
- Display zero for customers without qualifying purchases.
- Arrange the results from highest to lowest spending.
Tables — customers, orders, order_items, products

Expected output — 20 rows, including 7 customers with zero spending
 */

 USE joins_in_sql;

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM products;

-- Display customer ID, customer name, city, order ID, order date and order status for all customers, including those who have never placed an order.
SELECT c1.customer_id, c1.customer_name, c1.city, o1.order_id, o1.order_date, o1.order_status
FROM customers AS c1
LEFT JOIN orders AS o1
ON c1.customer_id = o1.customer_id;

-- Find the customer ID, customer name and city of customers who have never placed an order.
SELECT c1.customer_id, c1.customer_name, c1.city, COALESCE(o1.order_id, 0) AS Zero_Order
FROM customers AS c1
LEFT JOIN orders AS o1
ON c1.customer_id = o1.customer_id
WHERE o1.order_id IS NULL;
