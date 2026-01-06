-- SQL Retail Sales Analysis - p1 --
CREATE DATABASE SQL_PROJECT_1;

CREATE TABLE RETAIL_SALES (
	TRANSACTIONS_ID INT,
	SALE_DATE DATE,
	SALE_TIME TIME,
	CUSTOMER_ID INT,
	GENDER VARCHAR(20),
	AGE INT,
	CATEGORY VARCHAR(20),
	QUANTIY INT,
	PRICE_PER_UNIT FLOAT,
	COGS FLOAT,
	TOTAL_SALE FLOAT
);

-- TRY to look the glimppse of the data
SELECT
	*
FROM
	RETAIL_SALES
WHERE
	TRANSACTIONS_ID IS NULL
	OR SALE_DATE IS NULL
	OR SALE_TIME IS NULL
	OR CUSTOMER_ID IS NULL
	OR GENDER IS NULL
	OR CATEGORY IS NULL
	OR QUANTIY IS NULL
	OR PRICE_PER_UNIT IS NULL
	OR COGS IS NULL
	OR TOTAL_SALE IS NULL;

DELETE FROM RETAIL_SALES
WHERE
TRANSACTIONS_ID IS NULL
	OR SALE_DATE IS NULL
	OR SALE_TIME IS NULL
	OR CUSTOMER_ID IS NULL
	OR GENDER IS NULL
	OR CATEGORY IS NULL
	OR QUANTIY IS NULL
	OR PRICE_PER_UNIT IS NULL
	OR COGS IS NULL
	OR TOTAL_SALE IS NULL;

SELECT COUNT(*) FROM RETAIL_SALES;



--DATA EXPLORATION

-- HOW MANY SALES WE HAVE ?

SELECT COUNT(SALE_TIME) FROM RETAIL_SALES;

-- HOW MANY  UNIQUE CUSTOMER WE HAVE

SELECT COUNT(DISTINCT CUSTOMER_ID) FROM RETAIL_SALES;

--- HOW MANY CATAGORY WE HAVE
SELECT DISTINCT Category FROM RETAIL_SALES;




--- DATA ANALYSIS PROBLEMS

-- 1. SALES MADE ON  '2022-11-05'

SELECT * FROM RETAIL_SALES
WHERE SALE_DATE = '2022-11-05';


--2. ALL TRANSACTIONS WHERE THE CATAGORY IS CLOTHING AND
-- QUANTITY SOLD IS MORE THAN 10 IN THE MONTH OF NOV - 2022

SELECT 
    *
FROM RETAIL_SALES
WHERE CATEGORY = 'Clothing'
	AND
	TO_CHAR(SALE_DATE, 'YYYY-MM') = '2022-11'
    and quantiy >= 4

-- 3 total sales for each catagory

SELECT CATEGORY, SUM(TOTAL_SALE) AS total_sale_per_cate, COUNT(*) as Total_orders FROM RETAIL_SALES
GROUP BY CATEGORY
ORDER BY total_sale_per_cate ASC

-- 4 AVG age of the customers who purchased items from the 'Beauty' category.

SELECT CATEGORY, ROUND(AVG(AGE)) AS AGE_AVERAGE FROM RETAIL_SALES
GROUP BY CATEGORY
HAVING CATEGORY = 'Beauty';

-- 5 ALL TRANSACTION WHERE THE TOTAL SALE IS GREATER THAN 1000

SELECT transactions_id, total_sale FROM RETAIL_SALES
WHERE total_sale > 1000;

-- 6 total transaction made by each gender in each category

SELECT COUNT(transactions_id), 
	   gender, 
	   category 
FROM RETAIL_SALES
GROUP by category, gender
ORDER BY category;

-- 7 average age for each month

SELECT ROUND(AVG(total_sale)), DATE_TRUNC('month', sale_date) AS month FROM retail_sales
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY month ASC;
-- OR
SELECT EXTRACT(YEAR FROM sale_date) AS year,
	   EXTRACT(MONTH FROM sale_date) AS month,
	   ROUND(AVG(total_sale)) AS average_sale
	   RANK() OVER(PARTITION BY 
FROM retail_sales
GROUP BY 1, 2
ORDER BY 1,2;


-- top 5 customers based on the highest total sales

SELECT * FROM
(
SELECT  customer_id, 
		SUM(total_sale) AS  total_sales,
		RANK() OVER(ORDER BY SUM(total_sale) DESC) AS customer_rank 
FROM retail_sales
GROUP BY customer_id
)
WHERE customer_rank <= 5;


-- the number of unique customers who purchased items from each category.

SELECT category, COUNT(DISTINCT customer_id) AS unique_customer FROM retail_sales
GROUP BY category;

--- create each shift and number of orders on those shifts

WITH HOURLY_Shift AS (
SELECT *,
Case
	WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning' 
	WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
	ELSE 'Evening' 
END AS shift
FROM retail_sales
) 

SELECT 
	COUNT(*) AS number_of_orders,
	shift 
FROM HOURLY_shift
GROUP BY shift
ORDER BY number_of_orders; 




