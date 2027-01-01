-- SQL subquery practice
-- Select the database containing all four tables before starting.
-- Write each query under its question and run that query on its own.
-- Include at least one subquery per answer. Joins are allowed.
-- A delivered order has order_status = 'Delivered'.
-- Include all statuses when a question does not restrict the status.
-- For prices use products.list_price. For spending use orders.order_total.
-- Count each customer, product or order once unless the question says otherwise.

-- BASIC

-- Q1. Prices above the store average
-- Which products have a list price higher than the average list price of all products?
-- Tables    products
-- Return    product_id, product_name, list_price
-- Expected  39 rows




-- Q2. Largest delivered order
-- Find the delivered order with the highest order total. Include every order tied for the
-- highest value.
-- Tables    orders
-- Return    order_id, customer_id, order_total
-- Expected  1 row




-- Q3. Customers in the same city
-- Which other customers live in the same city as customer 1001? Look up the city in a
-- subquery and exclude customer 1001.
-- Tables    customers
-- Return    customer_id, customer_name, city
-- Expected  15 rows




-- Q4. Orders from Pune
-- Find all orders placed by customers who live in Pune. Include every order status.
-- Tables    customers, orders
-- Return    order_id, customer_id, order_date
-- Expected  79 rows




-- Q5. Customers with cancellations
-- Which customers have at least one order with the status 'Cancelled'? Return each
-- customer once.
-- Tables    customers, orders
-- Return    customer_id, customer_name
-- Expected  78 rows




-- Q6. Products nobody ordered
-- Which products have never appeared in order_items? A product in a cancelled order still
-- counts as ordered.
-- Tables    products, order_items
-- Return    product_id, product_name, category
-- Expected  8 rows




-- INTERMEDIATE

-- Q7. Repeat customers
-- Which customers have at least three delivered orders? Use a subquery to group orders by
-- customer. Return each customer once.
-- Tables    customers, orders
-- Return    customer_id, customer_name
-- Expected  68 rows




-- Q8. Prices above the category average
-- Which products cost more than the average list price in their own category? Compare
-- each product with all products in that category.
-- Tables    products
-- Return    product_id, product_name, category, list_price
-- Expected  41 rows




-- Q9. Orders without a delivery
-- Find customers who placed at least one order but have no delivered orders. Use EXISTS
-- and NOT EXISTS to check both conditions.
-- Tables    customers, orders
-- Return    customer_id, customer_name
-- Expected  5 rows




-- Q10. Electronics buyers
-- Which customers bought at least one product from the 'Electronics' category in a
-- delivered order? Return each customer once.
-- Tables    customers, orders, order_items, products
-- Return    customer_id, customer_name
-- Expected  75 rows




-- Q11. Second-highest order total
-- Find all delivered orders with the second-highest distinct order total among delivered
-- orders. Treat equal totals as one value.
-- Tables    orders
-- Return    order_id, customer_id, order_total
-- Expected  1 row




-- Q12. Latest order for each customer
-- Use a subquery in SELECT to show each customer's latest order date across all statuses.
-- Show NULL if they never placed an order.
-- Tables    customers, orders
-- Return    customer_id, customer_name, latest_order_date
-- Expected  180 rows




-- ADVANCED

-- Q13. Customers who spent more than average
-- Add up the delivered order totals for each customer. Which customers spent more than
-- the average of these customer totals? Include only customers with at least one
-- delivered order when calculating the average.
-- Tables    customers, orders
-- Return    customer_id, customer_name, total_spend
-- Expected  60 rows




-- Q14. Best-selling products in each category
-- For each category, find the products with the highest total quantity sold across
-- delivered orders. Count units, so a purchase of three contributes three units. Include
-- all products tied for first place.
-- Tables    products, order_items, orders
-- Return    category, product_id, product_name, units_sold
-- Expected  11 rows




-- Q15. Customers who bought from every category
-- Find customers who bought at least one product from every category in the product
-- catalogue. Purchases can span several delivered orders. Use a subquery to determine
-- which categories exist.
-- Tables    customers, orders, order_items, products
-- Return    customer_id, customer_name
-- Expected  5 rows




