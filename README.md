# 🛒 Retail Store SQL Project

## 📌 Project Overview

This project is an **End-to-End Retail Store Database Design and Analysis** built using **MySQL**. It demonstrates database design, table relationships, data manipulation, and business analysis using SQL queries.

The project simulates a real-world retail store system where customers place orders, make payments, and review products. SQL queries are used to generate valuable business insights such as revenue analysis, top-selling products, customer behavior, and payment trends.

---

## 📷 Project Dashboard

![Retail Store SQL Project](SQL%20project.png)

---

## 🎯 Objectives

- Design a normalized retail store database
- Establish relationships between entities
- Perform CRUD operations
- Analyze sales and customer data
- Generate business insights using SQL
- Practice advanced SQL concepts

---

## 🗄️ Database Schema

The project contains the following tables:

| Table Name | Description |
|------------|-------------|
| customers | Stores customer details |
| products | Stores product catalog |
| orders | Stores order information |
| order_items | Stores items in each order |
| payments | Stores payment transactions |
| product_reviews | Stores product ratings and reviews |

---

## 🔗 Entity Relationship Diagram (ERD)

### Customers
- customer_id (PK)
- name
- email
- phone
- created_at

### Orders
- order_id (PK)
- customer_id (FK)
- order_date
- status
- total_amount

### Products
- product_id (PK)
- name
- category
- price
- stock_quantity
- added_on

### Order Items
- order_item_id (PK)
- order_id (FK)
- product_id (FK)
- quantity
- item_price

### Payments
- payment_id (PK)
- order_id (FK)
- payment_date
- amount_paid
- method

### Product Reviews
- review_id (PK)
- product_id (FK)
- customer_id (FK)
- rating
- review_text
- review_date

---

## 🛠 Skills & Concepts Used

### Database Design (DDL)
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- Constraints

### Data Manipulation (DML)
- INSERT
- UPDATE
- DELETE

### SQL Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

### Aggregate Functions
- COUNT()
- SUM()
- AVG()
- GROUP BY

### Subqueries
- Correlated Subqueries
- Non-Correlated Subqueries

### Set Operations
- UNION
- INTERSECT

### Business Analysis
- Revenue Analysis
- Customer Analysis
- Product Analysis
- Sales Reporting

---

## 💻 Sample SQL Queries

### Total Revenue

```sql
SELECT SUM(total_amount) AS total_revenue
FROM orders;
```

### Top 5 Best Selling Products

```sql
SELECT p.name,
       SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC
LIMIT 5;
```

### Orders with Customer and Payment Method

```sql
SELECT o.order_id,
       c.name,
       o.order_date,
       o.total_amount,
       p.method
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN payments p
ON o.order_id = p.order_id;
```

---

## 📊 Key Business Insights

- 💰 Total Revenue Generated: ₹1,246,780
- 🏆 Top Customer: Aarav Sharma
- 📦 Top Category: Electronics
- 💳 Most Used Payment Method: UPI
- 🛒 Total Orders: 1,250+
- 📈 Average Order Value: ₹2,015.45

---

## 🚀 Tools Used

- MySQL
- MySQL Workbench
- SQL

---

## 📚 What I Learned

- Relational Database Design
- SQL Query Optimization
- Advanced Joins
- Aggregate Functions
- Subqueries
- Set Operations
- Business Data Analysis
- Problem Solving with SQL

---

## 👨‍💻 Author

**Laxmikant Sahu**

📧 laxmikantsahu0409@gmail.com

🔗 LinkedIn: https://linkedin.com/in/laxmikant-sahu-433a03290

---

### ⭐ If you found this project useful, don't forget to star the repository!
