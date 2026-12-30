CREATE DATABASE ecommerce_sales;

SHOW DATABASES;

use ecommerce_sales;

CREATE TABLE olist_customers_dataset (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10)
);


CREATE TABLE olist_orders_dataset (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME
);



CREATE TABLE olist_products_dataset (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);


CREATE TABLE olist_sellers_dataset (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state VARCHAR(10)
);



CREATE TABLE olist_order_items_dataset (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id)
);



CREATE TABLE olist_order_payments_dataset (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(50),
    payment_installments INT,
    payment_value DECIMAL(10,2),
    PRIMARY KEY (order_id, payment_sequential)
);



CREATE TABLE olist_order_reviews_dataset (
    review_id VARCHAR(50) PRIMARY KEY,
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME
);



CREATE TABLE olist_geolocation_dataset (
    geolocation_zip_code_prefix INT,
    geolocation_lat DECIMAL(10,7),
    geolocation_lng DECIMAL(10,7),
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);



CREATE TABLE product_category_name_translation (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
);



SHOW TABLES;


DESCRIBE olist_customers_dataset;

DESCRIBE olist_orders_dataset;

DESCRIBE olist_products_dataset;

DESCRIBE olist_sellers_dataset;

DESCRIBE olist_order_items_dataset;

DESCRIBE olist_order_payments_dataset;

DESCRIBE olist_order_reviews_dataset;

DESCRIBE olist_geolocation_dataset;

DESCRIBE product_category_name_translation;


select * From  olist_customers_dataset;

select * From  olist_orders_dataset;

select * From  olist_products_dataset; 

select * From   olist_sellers_dataset;

select * From   olist_order_items_dataset;

select * From  olist_order_payments_dataset;

select * From   olist_order_reviews_dataset;

select * From  olist_geolocation_dataset;

select * From   product_category_name_translation;




SELECT 'customers' AS table_name, COUNT(*) AS total_records
FROM olist_customers_dataset

UNION ALL

SELECT 'orders', COUNT(*)
FROM olist_orders_dataset

UNION ALL

SELECT 'products', COUNT(*)
FROM olist_products_dataset

UNION ALL

SELECT 'sellers', COUNT(*)
FROM olist_sellers_dataset

UNION ALL

SELECT 'order_items', COUNT(*)
FROM olist_order_items_dataset

UNION ALL

SELECT 'payments', COUNT(*)
FROM olist_order_payments_dataset

UNION ALL

SELECT 'reviews', COUNT(*)
FROM olist_order_reviews_dataset

UNION ALL

SELECT 'geolocation', COUNT(*)
FROM olist_geolocation_dataset

UNION ALL

SELECT 'category_translation', COUNT(*)
FROM product_category_name_translation;




USE ecommerce_sales;

SHOW TABLES;

-- =========================================
-- E-COMMERCE SALES ANALYSIS
-- Database: ecommerce_sales
-- Total Questions: 40
-- Tool: MySQL Workbench
-- =========================================


-- Basic SQL

-- Q1. How many customers are available in the dataset?

SELECT COUNT(*) AS total_customers
FROM olist_customers_dataset;



-- Q2. How many orders are available?

SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;



-- Q3. How many unique customers are available?

SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset;



-- Q4. How many products are available?

SELECT COUNT(*) AS total_products
FROM olist_products_dataset;



-- Q5. How many sellers are available?

SELECT COUNT(*) AS total_sellers
FROM olist_sellers_dataset;



-- Q6. Display all order statuses.

SELECT DISTINCT order_status
FROM olist_orders_dataset;



-- Q7. Find the number of orders by order status.
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;



-- Q8. Find the top 10 customer cities.
SELECT
    customer_city,
    COUNT(*) AS total_customers
FROM olist_customers_dataset
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;



-- Q9. Find the number of customers in each state.

SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY total_customers DESC;



-- Q10. Find the top 10 product categories.

SELECT
    product_category_name,
    COUNT(*) AS total_products
FROM olist_products_dataset
GROUP BY product_category_name
ORDER BY total_products DESC
LIMIT 10;



--  Filtering and Sorting 

-- Q11. Find all delivered orders.
SELECT *
FROM olist_orders_dataset
WHERE order_status = 'delivered';



-- Q12. Find all cancelled orders.

SELECT *
FROM olist_orders_dataset
WHERE order_status = 'canceled';



-- Q13. Find orders placed in 2017.

SELECT *
FROM olist_orders_dataset
WHERE YEAR(order_purchase_timestamp) = 2017;



-- Q14. Find the top 10 most expensive products.

SELECT
    product_id,
    price
FROM olist_order_items_dataset
ORDER BY price DESC
LIMIT 10;



-- Q15. Find products with a price greater than 500.

SELECT
    product_id,
    price
FROM olist_order_items_dataset
WHERE price > 500
ORDER BY price DESC;



-- Q16. Find orders with payment value greater than 500.

SELECT
    order_id,
    payment_value
FROM olist_order_payments_dataset
WHERE payment_value > 500
ORDER BY payment_value DESC;



-- Q17. Find the top 10 highest-rated reviews.

SELECT
    review_id,
    order_id,
    review_score
FROM olist_order_reviews_dataset
ORDER BY review_score DESC
LIMIT 10;



-- Q18. Find products with missing category names.

SELECT *
FROM olist_products_dataset
WHERE product_category_name IS NULL;


-- Q19. Find customers from São Paulo state (SP).

SELECT *
FROM olist_customers_dataset
WHERE customer_state = 'SP';



-- Q20. Find orders that have not been delivered.

SELECT *
FROM olist_orders_dataset
WHERE order_status <> 'delivered';



-- Aggregate Functions 

-- Q21. Calculate total sales revenue.

SELECT
    ROUND(SUM(price), 2) AS total_revenue
FROM olist_order_items_dataset;



-- Q22. Calculate average order item price.

SELECT
    ROUND(AVG(price), 2) AS average_price
FROM olist_order_items_dataset;



-- Q23. Find the maximum product price.

SELECT
    MAX(price) AS highest_price
FROM olist_order_items_dataset;



-- Q24. Find the minimum product price.

SELECT
    MIN(price) AS lowest_price
FROM olist_order_items_dataset;



-- Q25. Calculate total freight charges.

SELECT
    ROUND(SUM(freight_value), 2) AS total_freight
FROM olist_order_items_dataset;



-- Q26. Find total payment by payment type.

SELECT
    payment_type,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_payment DESC;



-- Q27. Find the most popular payment method.

SELECT
    payment_type,
    COUNT(*) AS total_transactions
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_transactions DESC
LIMIT 1;



-- Q28. Find average review score.

SELECT
    ROUND(AVG(review_score), 2) AS average_review_score
FROM olist_order_reviews_dataset;



-- Q29. Count reviews by review score.

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score DESC;



-- Q30. Find monthly order counts.

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_month
ORDER BY order_month;



--  SQL Joins 


-- Q31. Find the top 10 customers who placed the most orders.

SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC
LIMIT 10;



-- Q32. Find total sales revenue by product category.

SELECT
    COALESCE(t.product_category_name_english,
             p.product_category_name) AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;



-- Q33. Find the top 10 sellers by sales revenue.

SELECT
    s.seller_id,
    s.seller_city,
    s.seller_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_sellers_dataset s
JOIN olist_order_items_dataset oi
    ON s.seller_id = oi.seller_id
GROUP BY
    s.seller_id,
    s.seller_city,
    s.seller_state
ORDER BY total_revenue DESC
LIMIT 10;



-- Q34. Calculate the average delivery time in days.

SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ), 2
    ) AS avg_delivery_days
FROM olist_orders_dataset
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;



-- Q35. Find the number of orders delivered after the estimated delivery date.

SELECT
    COUNT(*) AS late_delivered_orders
FROM olist_orders_dataset
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
AND order_estimated_delivery_date IS NOT NULL
AND order_delivered_customer_date > order_estimated_delivery_date;



--  Advanced SQL

-- Q36. Find repeat customers who placed more than one order.

SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;



-- Q37. Find the top 10 highest-value orders.

SELECT
    order_id,
    ROUND(SUM(price + freight_value), 2) AS order_value
FROM olist_order_items_dataset
GROUP BY order_id
ORDER BY order_value DESC
LIMIT 10;



-- Q38. Find the percentage of total payments by payment type.

SELECT
    payment_type,
    ROUND(SUM(payment_value), 2) AS total_payment,

    ROUND(
        SUM(payment_value) * 100 /
        (SELECT SUM(payment_value)
         FROM olist_order_payments_dataset),
        2
    ) AS payment_percentage

FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY payment_percentage DESC;



-- Q39. Calculate monthly sales revenue.

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    ROUND(SUM(oi.price), 2) AS monthly_revenue
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY order_month
ORDER BY order_month;



-- Q40. Rank product categories based on total revenue.

WITH category_sales AS (
    SELECT
        COALESCE(t.product_category_name_english,
                 p.product_category_name) AS category,
        SUM(oi.price) AS total_revenue
    FROM olist_order_items_dataset oi
    JOIN olist_products_dataset p
        ON oi.product_id = p.product_id
    LEFT JOIN product_category_name_translation t
        ON p.product_category_name = t.product_category_name
    GROUP BY category
)

SELECT
    category,
    ROUND(total_revenue, 2) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank
FROM category_sales
ORDER BY revenue_rank;