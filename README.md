# 🛒 E-Commerce Sales Analysis Using SQL

## 📌 Project Overview

This project focuses on analyzing an E-Commerce dataset using **MySQL** to extract meaningful business insights related to customers, orders, products, sellers, payments, reviews, and sales performance.

The project uses SQL queries to perform data exploration, filtering, aggregation, sorting, joins, and advanced analysis to understand business performance and customer purchasing behavior.

## 🎯 Project Objectives

- Analyze customer and order information.
- Identify top-performing product categories.
- Analyze sales revenue and payment methods.
- Identify top customers and sellers.
- Understand monthly order trends.
- Analyze customer reviews and ratings.
- Calculate average delivery time.
- Identify delayed deliveries.
- Analyze repeat customer behavior.
- Rank product categories based on revenue.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database management |
| MySQL Workbench | SQL query execution |
| SQL | Data analysis |
| GitHub | Project hosting and version control |
| CSV | Dataset format |

## 📂 Dataset Information

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

The dataset contains information about Brazilian e-commerce transactions.

**Total Tables: 9**

| No. | Table Name | Description |
|---|---|---|
| 1 | olist_customers_dataset | Customer information |
| 2 | olist_orders_dataset | Order details |
| 3 | olist_products_dataset | Product information |
| 4 | olist_sellers_dataset | Seller information |
| 5 | olist_order_items_dataset | Order item and price details |
| 6 | olist_order_payments_dataset | Payment information |
| 7 | olist_order_reviews_dataset | Customer reviews and ratings |
| 8 | olist_geolocation_dataset | Customer and seller location data |
| 9 | product_category_name_translation | Product category translations |

## 🗂️ Database Creation

Database name: `ecommerce_sales`

```sql
CREATE DATABASE ecommerce_sales;

USE ecommerce_sales;

SHOW TABLES;
```

## 📊 Project Analysis – 40 SQL Questions

### 1. Basic SQL (Q1–Q10)

1. Count total customers.
2. Count total orders.
3. Count unique customers.
4. Count total products.
5. Count total sellers.
6. Display all order statuses.
7. Find orders by order status.
8. Find the top 10 customer cities.
9. Find customers in each state.
10. Find the top 10 product categories.

### 2. Filtering and Sorting (Q11–Q20)

11. Find all delivered orders.
12. Find all cancelled orders.
13. Find orders placed in 2017.
14. Find the top 10 most expensive products.
15. Find products with a price greater than 500.
16. Find orders with payment value greater than 500.
17. Find the top 10 highest-rated reviews.
18. Find products with missing category names.
19. Find customers from São Paulo (SP).
20. Find orders that have not been delivered.

### 3. Aggregate Functions (Q21–Q30)

21. Calculate total sales revenue.
22. Calculate average order item price.
23. Find the maximum product price.
24. Find the minimum product price.
25. Calculate total freight charges.
26. Find total payment by payment type.
27. Find the most popular payment method.
28. Calculate average review score.
29. Count reviews by review score.
30. Find monthly order counts.

### 4. SQL Joins (Q31–Q35)

31. Find the top 10 customers who placed the most orders.
32. Find total sales revenue by product category.
33. Find the top 10 sellers by sales revenue.
34. Calculate average delivery time in days.
35. Find orders delivered after the estimated delivery date.

### 5. Advanced SQL (Q36–Q40)

36. Find repeat customers who placed more than one order.
37. Find the top 10 highest-value orders.
38. Calculate the percentage of total payments by payment type.
39. Calculate monthly sales revenue.
40. Rank product categories based on total revenue.

## 💡 SQL Concepts Covered

- CREATE DATABASE
- CREATE TABLE
- USE
- SHOW DATABASES
- SHOW TABLES
- DESCRIBE
- SELECT
- WHERE
- DISTINCT
- ORDER BY
- GROUP BY
- LIMIT
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()
- ROUND()
- UNION ALL
- INNER JOIN
- LEFT JOIN
- COALESCE()
- DATEDIFF()
- DATE_FORMAT()
- YEAR()
- HAVING
- Subqueries
- Common Table Expressions (CTE)
- Window Functions
- DENSE_RANK()

## 📁 Project Folder Structure

E-Commerce-Sales-Analysis-SQL/
│
├── README.md
│
├── SQL/
│   └── ecommerce_sales_analysis.sql
│
└── Dataset/
    ├── olist_customers_dataset.csv
    ├── olist_orders_dataset.csv
    ├── olist_products_dataset.csv
    ├── olist_sellers_dataset.csv
    ├── olist_order_items_dataset.csv
    ├── olist_order_payments_dataset.csv
    ├── olist_order_reviews_dataset.csv
    ├── olist_geolocation_dataset.csv
    └── product_category_name_translation.csv
```

## 🚀 How to Run This Project

1. Install MySQL Server and MySQL Workbench.
2. Download the Brazilian E-Commerce Public Dataset by Olist.
3. Open MySQL Workbench.
4. Create a database named `ecommerce_sales`.
5. Create all 9 tables using the provided SQL queries.
6. Import CSV data into the respective tables.
7. Verify the imported data using SELECT queries.
8. Execute the 40 SQL questions step by step.
9. Review the query results and business insights.

## 📈 Key Business Insights

This project is designed to explore:

- Customer distribution across different cities and states.
- Most frequently purchased product categories.
- Sales revenue generated by different categories.
- Top revenue-generating sellers.
- Popular customer payment methods.
- Monthly order and revenue trends.
- Customer satisfaction through review scores.
- Delivery performance and delays.
- Repeat customer purchasing patterns.

*Actual findings and numerical insights can be added after completing the analysis.*

## 📚 Dataset Source

Brazilian E-Commerce Public Dataset by Olist – Kaggle

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Author : Sushant Shilimkar
📧 Email:sushantshilimkar005@gmail.com

🔗 LinkedIn: https://www.linkedin.com/in/sushant-shilimkar-24b7a2351?utm_source=share_via&utm_content=profile&utm_medium=member_android

💻 GitHub: https://github.com/sushantshilimkar005-ship-it Aspiring Data Analyst  

## ⭐ Project Status

Completed – Database creation, CSV data import, and 40 SQL analysis queries.

---

If you find this project useful, feel free to explore the SQL queries and analysis.

👨‍💻 Author : Sushant Shilimkar
📧 Email:sushantshilimkar005@gmail.com

🔗 LinkedIn: https://www.linkedin.com/in/sushant-shilimkar-24b7a2351?utm_source=share_via&utm_content=profile&utm_medium=member_android

💻 GitHub: https://github.com/sushantshilimkar005-ship-it Aspiring Data Analyst | SQL Enthusiast
**Thank you for visiting my project!**
