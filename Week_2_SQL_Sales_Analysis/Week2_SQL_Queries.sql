
-- ==========================================
-- WEEK 2: SQL FOR DATA ANALYSIS
-- Table Name: Sales_Data2
-- ==========================================


-- 1. SELECT: Display all records

SELECT *
FROM Sales_Data2;


-- 2. SELECT: Display selected columns

SELECT customer_name, category, total_price
FROM Sales_Data2;


-- 3. WHERE: Filter orders above 10000

SELECT *
FROM Sales_Data2
WHERE total_price > 10000;


-- 4. GROUP BY: Total sales by category

SELECT
    category,
    SUM(total_price) AS total_sales
FROM Sales_Data2
GROUP BY category;


-- 5. GROUP BY: Total sales by region

SELECT
    region,
    SUM(total_price) AS total_sales
FROM Sales_Data2
GROUP BY region;


-- 6. ORDER BY: Display highest sales first

SELECT *
FROM Sales_Data2
ORDER BY total_price DESC;


-- 7. SUM: Calculate total sales

SELECT
    SUM(total_price) AS total_sales
FROM Sales_Data2;


-- 8. AVG: Calculate average order value

SELECT
    AVG(total_price) AS average_order_value
FROM Sales_Data2;


-- 9. COUNT: Count total orders

SELECT
    COUNT(*) AS total_orders
FROM Sales_Data2;


-- 10. JOIN: Join sales with category-wise summary

SELECT
    s.customer_name,
    s.category,
    s.total_price,
    c.category_total
FROM Sales_Data2 AS s
INNER JOIN (
    SELECT
        category,
        SUM(total_price) AS category_total
    FROM Sales_Data2
    GROUP BY category
) AS c
ON s.category = c.category;


-- 11. SUBQUERY: Find orders above average order value

SELECT *
FROM Sales_Data2
WHERE total_price > (
    SELECT AVG(total_price)
    FROM Sales_Data2
);


-- 12. CASE: Classify orders by sales amount

SELECT
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 20000 THEN 'High Sales'
        WHEN total_price >= 10000 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS sales_category
FROM Sales_Data2;


-- 13. ASSIGNMENT: Find top 10 customers

SELECT
    customer_name,
    SUM(total_price) AS total_sales
FROM Sales_Data2
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- 14. ASSIGNMENT: Average order value per customer

SELECT
    customer_name,
    AVG(total_price) AS average_order_value
FROM Sales_Data2
GROUP BY customer_name;
