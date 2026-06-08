create database WarehouseData

select * from fact_sales
select * from dim_customers
select * from dim_products


--Year wise sales analysis
SELECT
YEAR(order_date) AS YEAR,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date)
ORDER BY total_sales DESC
--Best year for sales is 2013 and worst year for sales is 2010.


--Month wise sales analysis
SELECT
MONTH(order_date) AS MONTH,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY MONTH(order_date)
ORDER BY total_sales DESC
--Best Month for sales is December
--Worst month for sales is February



--Year and Month wise
SELECT
YEAR(order_date) AS order_year,
MONTH(order_date) AS order_month,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY YEAR(order_date), MONTH(order_date)

--Year and month wise sales
SELECT
DATETRUNC(month, order_date) AS order_date,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(month, order_date)
ORDER BY DATETRUNC(month, order_date)

--Format wise but sorted is not work here
SELECT
FORMAT(order_date, 'yyyy-MMM') AS order_date,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY Format(order_date, 'yyyy-MMM') 
ORDER BY Format(order_date, 'yyyy-MMM')


SELECT * FROM dim_products ORDER BY product_id ASC



--order_date column has error
SELECT order_date
FROM fact_sales
WHERE YEAR(order_date) = 1900

--Remove error those have incorrect dates.
UPDATE fact_sales
SET order_date = NULL
WHERE YEAR(order_date) = 1900





