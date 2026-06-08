--/ * Analyze the yearly performance of products by comparing their sales
--to both the average sales performance of the product and the previous year's sales * /



--Yearly Total Sales by Product
SELECT
YEAR(f.order_date) AS order_year,
p.product_name,
SUM(f.sales_amount) AS Total_Sales
FROM fact_sales f LEFT JOIN
dim_products p
ON f.product_key = p.product_key
WHERE order_date IS NOT NULL
GROUP BY YEAR(f.order_date), p.product_name





WITH yearly_product_sales
AS 
(
SELECT
YEAR(f.order_date) AS order_year,
p.product_name,
SUM(f.sales_amount) AS current_Sales
FROM fact_sales f LEFT JOIN
dim_products p
ON f.product_key = p.product_key
WHERE order_date IS NOT NULL
GROUP BY YEAR(f.order_date), p.product_name
)
SELECT
order_year,
product_name,
current_sales,
AVG(current_sales) OVER (PARTITION BY product_name) AS avg_sales,
current_sales - AVG(current_sales) OVER (PARTITION BY product_name) AS diff_avg,

CASE WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) >0 THEN 'Above Average'
	WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) <0 THEN 'Below Average'
	ELSE 'Avg'
END avg_change,

--Year_over_Year Analysis
LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS prev_year_sales,
current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS diff_prev_year_sales,
CASE WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) >0 THEN 'Increasing'
	 WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) <0 THEN 'Decreasing'
	 ELSE 'No Change'
END prev_year_change
FROM yearly_product_sales
ORDER BY product_name, order_year



