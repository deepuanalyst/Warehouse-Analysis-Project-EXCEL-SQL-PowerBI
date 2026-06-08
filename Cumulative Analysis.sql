
select * from fact_sales
select * from dim_customers
select * from dim_products

-- Calculate the total sales per month and the running total of sales over time

--It's add previous month total_sales also like 43419 + 469795 = 513214
SELECT
order_date,
total_sales,
SUM(total_sales) OVER (ORDER BY order_date) AS Running_Total_Sales
FROM
(
SELECT
DATETRUNC(month, order_date) AS order_date,
SUM(sales_amount) AS total_sales
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(month, order_date)
) t





--Moving total_sales by Year 
SELECT
order_date,
total_sales,
SUM(total_sales) OVER (ORDER BY order_date) AS Running_Total_Sales
FROM
(
SELECT
DATETRUNC(YEAR, order_date) AS order_date,
SUM(sales_amount) AS total_sales
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(YEAR, order_date)
) t




--Moving total_sales and avg_price by Year
SELECT
order_date,
total_sales,
SUM(total_sales) OVER (ORDER BY order_date) AS Running_Total_Sales,
ROUND(AVG(Avg_Price) OVER (ORDER BY order_date),2) AS Running_Avg_Price
FROM
(
SELECT
DATETRUNC(YEAR, order_date) AS order_date,
SUM(sales_amount) AS total_sales,
AVG(price) as Avg_Price
FROM fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(YEAR, order_date)
) t



