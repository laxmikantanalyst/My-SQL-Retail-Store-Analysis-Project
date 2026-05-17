-- ----------------------LEVEL 1 BASIC--------------------
-- 1. Retrieve customer names and emails for email marketing

SELECT name, email
FROM customers;

-- 2. View complete product catalog with all available details

SELECT *
FROM products;

-- 3. List all unique product categories

SELECT DISTINCT category
FROM products;

-- 4. Show all products priced above ₹1,000

SELECT *
FROM products
WHERE price > 1000;

-- 5. Display products within a mid-range price bracket

SELECT *
FROM products
WHERE price BETWEEN 2000 AND 5000;

-- 6. Fetch data for specific customer IDs

SELECT *
FROM customers
WHERE customer_id IN (1, 5, 8);

-- 7. Identify customers whose names start with 'A'

SELECT *
FROM customers
WHERE name LIKE 'A%';

-- 8. List electronics products priced under ₹3,000

SELECT *
FROM products
WHERE category = 'Electronics'
AND price < 3000;

-- 9. Display product names and prices in descending order of price

SELECT name, price
FROM products
ORDER BY price DESC;

-- 10. Display product names and prices sorted by price and then by name

SELECT name, price
FROM products
ORDER BY price DESC, name ASC;

-- ----------------------LEVEL 2 Filtering and Formating---------------------------

-- 1. Retrieve orders where customer information is missing

SELECT o.*
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 2. Display customer names and emails using column aliases

SELECT name AS 'Customer_Name',
       email AS 'Email_Address'
FROM customers;

-- 3. Calculate total value per ordered item

SELECT order_id,
       product_id,
       quantity,
       item_price,
       (quantity * item_price) AS total_value
FROM order_items;

-- 4. Combine customer name and phone number in one column

SELECT CONCAT(name, ' - ', phone) AS Customer_Name_Contact
FROM customers;

-- 5. Extract only the date part from order timestamps

SELECT  order_id,
		customer_id,
		DATE(order_date), status,total_amount AS order_day
FROM orders;

-- 6. List products that do not have any stock left

SELECT *
FROM products
WHERE stock_quantity = 0;

-- ----------------LEVEL 3 Aggregation-----------------

-- 1. Count the total number of orders placed

SELECT COUNT(*) AS total_orders
FROM orders;


-- 2. Calculate total revenue collected from all orders

SELECT SUM(total_amount) AS total_revenue
FROM orders;

-- 3. Calculate the average order value

SELECT AVG(total_amount) AS average_order_value
FROM orders;

-- 4. Count customers who have placed at least one order

SELECT COUNT(DISTINCT customer_id) AS active_customers
FROM orders;

-- 5. Find the number of orders placed by each customer

SELECT customer_id,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id;

-- 6. Find total sales amount made by each customer

SELECT customer_id,
       SUM(total_amount) AS total_sales
FROM orders
GROUP BY customer_id;

-- 7. List the number of products sold per category

SELECT p.category,
       SUM(oi.quantity) AS products_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category;

-- 8. Find the average item price per category

SELECT category,
       round(AVG(price),2) AS average_price
FROM products
GROUP BY category;

-- 9. Show number of orders placed per day

SELECT DATE(order_date) AS order_day,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY DATE(order_date)
ORDER BY order_day;

-- 10. List total payments received per payment method

SELECT method,
       SUM(amount_paid) AS total_payment
FROM payments
GROUP BY method;

-- -----------------Level 4: Multi-Table Queries (JOINS)----------------------

-- 1. Retrieve order details along with customer name

SELECT c.name AS customer_name,
		o.order_id,
        o.order_date,
        o.total_amount
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id; 

-- 2. Get list of products that have been sold

SELECT DISTINCT p.product_id,
                p.name 
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id;


-- 3.  List all orders with their payment method

SELECT o.order_id,
       o.order_date,
       o.total_amount,
       p.method AS payment_method
FROM orders o
INNER JOIN payments p
ON o.order_id = p.order_id;


-- 4. Get list of customers and their orders

SELECT c.customer_id,
       c.name,
       o.order_id,
       o.order_date,
       o.total_amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;


-- 5. List all products along with order item quantity

SELECT p.product_id,
       p.name,
       oi.quantity
FROM products p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id;


-- 6. List all payments including those with no matching orders

select p.* from payments p left join orders o
on p.order_id = o.order_id where o.order_id is null;

-- 7.  Combine customer, order, and payment data

SELECT c.name AS customer_name, o.order_id,o.order_date,o.total_amount,p.payment_id,p.method,p.amount_paid
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN payments p
ON o.order_id = p.order_id;

-- ---------------Level 5: Subqueries (Inner Queries)-----------------


-- 1. List products priced above average product price

SELECT *
FROM products
WHERE price >
(
    SELECT AVG(price)
    FROM products
);


-- 2. Find customers who have placed at least one order

SELECT *
FROM customers
WHERE customer_id IN
(
    SELECT customer_id
    FROM orders
);


-- 3. Show orders above the customer's average order amount

SELECT *
FROM orders o
WHERE total_amount >
(
    SELECT AVG(total_amount)
    FROM orders
    WHERE customer_id = o.customer_id
);


-- 4. Display customers who haven't placed any orders

SELECT *
FROM customers
WHERE customer_id NOT IN
(
    SELECT customer_id
    FROM orders
);


-- 5. Show products that were never ordered

SELECT *
FROM products
WHERE product_id NOT IN
(
    SELECT prod	uct_id
    FROM order_items
);


-- 6. Show highest value order per customer

SELECT *
FROM orders o
WHERE total_amount =
(
    SELECT MAX(total_amount)
    FROM orders
    WHERE customer_id = o.customer_id
);


-- 7. Highest order per customer including customer names

SELECT c.name,o.order_id,o.total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id WHERE o.total_amount =
(
    SELECT MAX(total_amount)
    FROM orders
    WHERE customer_id = o.customer_id
);


-- -----------------Level 6: Set Operations-------------------

-- 1. Customers who placed orders or written reviews

SELECT customer_id
FROM orders

UNION

SELECT customer_id
FROM product_reviews;


-- 2. Customers who placed orders and also reviewed products

SELECT DISTINCT c.customer_id, c.name
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN product_reviews pr
    ON c.customer_id = pr.customer_id;
-- -----------------------------------------The End-----------------------------------
