SELECT *
FROM superstore 
LIMIT 10;

-- Basic Overview

SELECT
	sum(Sales) AS total_sales,
	sum(profit) AS total_profits,
	count(DISTINCT order_id) AS total_orders,
	sum(quantity) AS total_quantities_sold
FROM superstore;



-- Sales by Category Overall

SELECT 
	category,
	sum(Sales) AS total_sales,
	sum(profit) AS total_profits
FROM
	superstore
GROUP BY 
	category
order BY 
	total_sales DESC;
	
	
-- Sales by Category yearly

SELECT 
	EXTRACT(YEAR FROM order_date::date) AS order_year,
	category,
	sum(Sales) AS total_sales,
	sum(profit) AS total_profits
FROM
	superstore
GROUP BY 
	category,
	order_year
order BY 
	order_year,
	total_sales DESC;




--Sales by region Overall

SELECT 
	region,
	ROUND(SUM(Sales)) AS total_Sales,
	round(sum(profit)) AS total_profits
FROM
	superstore
GROUP BY 
	region
order BY 
	total_sales DESC;


--Sales by region yearly

SELECT 
	EXTRACT(YEAR FROM order_date::date) AS order_year,
	region,
	ROUND(SUM(Sales)) AS total_Sales,
	round(sum(profit)) AS total_profits
FROM
	superstore
GROUP BY 
	order_year,
	region
order BY
	order_year,
	total_sales DESC;


-- Top 10 States by Profit

SELECT
	state,
	round(sum(profit)) AS total_profits
FROM 
	superstore
GROUP BY
	state
ORDER BY 
	total_profits DESC
LIMIT 10;


-- Lowest 10 States by Profit (loss)

SELECT
	state,
	round(sum(profit)) AS total_profits
FROM 
	superstore
GROUP BY
	state
ORDER BY 
	total_profits Asc
LIMIT 10;



-- Discount impact on Profit

SELECT 
	CASE 
		WHEN discount = 0 THEN 'No Discount'
		WHEN discount BETWEEN 0.1 AND 0.2 THEN 'Low Discount'
		WHEN discount BETWEEN 0.2 AND 0.4 THEN 'Mid Discount'
		ELSE 'High Discount'
	END AS discount_level,
	sum(sales) AS total_sales,
	sum(profit) AS total_profits
FROM
	superstore
GROUP BY
	discount_level
ORDER BY
	total_profits;



-- Monthly sales trend

SELECT 
	
	to_char(order_date::date, 'mm-Mon') AS order_month,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
GROUP BY 
	order_month
ORDER BY
	order_month;



--Yearly Performance overall

SELECT 
	
	to_char(order_date::date, 'yyyy') AS order_year,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
GROUP BY 
	order_year
ORDER BY
	order_year;


--Yearly Performance by category

SELECT 
	to_char(order_date::date, 'yyyy') AS order_year,
	category,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
GROUP BY 
	order_year,
	category
ORDER BY
	order_year,
	total_sales Desc;


--Yearly Performance by region

SELECT 
	to_char(order_date::date, 'yyyy') AS order_year,
	region,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
GROUP BY 
	order_year,
	region
ORDER BY
	order_year,
	total_sales Desc;





--Yearly Performance by segment

SELECT 
	to_char(order_date::date, 'yyyy') AS order_year,
	segment,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
GROUP BY 
	order_year,
	segment
ORDER BY
	order_year,
	total_sales Desc;





--Yearly Performance by segment (with where clause)

SELECT 
	to_char(order_date::date, 'yyyy') AS order_year,
	segment,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
WHERE region = 'Central' AND category = 'Furniture'
GROUP BY 
	order_year,
	segment
ORDER BY
	order_year,
	total_sales Desc;



-- Top 10 customers by Sales overall

SELECT DISTINCT category
 FROM superstore;
 
 
 SELECT
	DISTINCT customer_id AS customer_id,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits
FROM
	superstore
GROUP BY
	customer_id
ORDER BY
	total_sales DESC
LIMIT 10;


-- Top 10 customers by Sales (furniture)

 
 SELECT
	DISTINCT customer_id AS customer_id,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits
FROM
	superstore
WHERE
	category = 'Furniture'
GROUP BY
	customer_id
ORDER BY
	total_sales DESC
LIMIT 10;


-- Top 10 customers by Sales (office supplies)

 
 SELECT
	DISTINCT customer_id AS customer_id,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits
FROM
	superstore
WHERE
	category = 'Office Supplies'
GROUP BY
	customer_id
ORDER BY
	total_sales DESC
LIMIT 10;


-- Top 10 customers by Sales (Technology)

 
 SELECT
	DISTINCT customer_id AS customer_id,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits
FROM
	superstore
WHERE
	category = 'Technology'
GROUP BY
	customer_id
ORDER BY
	total_sales DESC
LIMIT 10;



-- Most profitable customer segment

SELECT 
	segment,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
GROUP BY 
	segment
ORDER BY
	total_sales Desc;


-- Most profitable customer segment (for each region)

SELECT 
	segment,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
WHERE
	region = 'Central'	--west,south,east
GROUP BY 
	segment
ORDER BY
	total_sales Desc;




SELECT * FROM superstore s LIMIT 10;

-- shipping and operational insights

SELECT
	ship_mode,
	round(sum(sales)) AS total_sales,
	round(sum(profit)) AS total_profits,
	count(order_id) AS total_orders
FROM
	superstore
GROUP BY
	ship_mode
ORDER BY
	total_profits DESC;



-- Average delivery time

SELECT
	DISTINCT ship_mode,
	round(avg(ship_date::date - order_date::date)) AS avg_delivery_date
FROM
	superstore
GROUP BY
	ship_mode
