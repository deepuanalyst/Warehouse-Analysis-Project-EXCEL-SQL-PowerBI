
--select * from fact_sales
--select * from dim_customers
--select * from dim_products

WITH products_segments AS
(Select product_key, product_name, cost,
CASE WHEN cost <100 then 'Below 100'
	 WHEN cost BETWEEN 100 AND 500 THEN '100-500'
	 WHEN cost BETWEEN 500 AND 1000 THEN '500-1000'
	 ELSE 'Above 1000'
END cost_ranges
from dim_products)

SELECT cost_ranges,COUNT(product_key) AS Total_Products
FROM products_segments
GROUP BY cost_ranges
ORDER BY Total_Products DESC


--Key Insights
--Most products (211 out of 295) are priced below 500.
--The company/product catalog is heavily focused on affordable products.
--There is a sharp decline in product count after the 500 price mark.
--High-priced products (Above 1000) form only a small portion of the inventory.
--This may indicate:
--stronger demand in low-price categories,
--budget-focused customers,
--or a strategy targeting mass-market sales.

--Affordable products dominate the inventory.
--Premium segment may have growth opportunities if demand exists.
--Marketing and stock planning should prioritize lower-price ranges
--because they contribute most of the product volume.



--/ *Group customers into three segments based on their spending behavior:
--- VIP: Customers with at least 12 months of history and spending more than €5,000.
--Regular: Customers with at least 12 months of history but spending €5,000 or less.
--New: Customers with a lifespan less than 12 months.
--And find the total number of customers by each group

WITH customer_segment AS (
SELECT
c.customer_key,
SUM(f.sales_amount) AS Total_Spending,
MIN(order_date) AS First_Order,
MAX(order_date) AS Last_Order,
DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS Lifespan
FROM fact_sales f
LEFT JOIN dim_customers c
ON c.customer_key = f.customer_key
GROUP BY c.customer_key)

SELECT
COUNT(customer_key) AS Total_Customers,
customer_categories
FROM
	(SELECT *,
	CASE WHEN Lifespan >=12 AND Total_Spending >5000 THEN 'VIP_Customer'
		 WHEN Lifespan >=12 AND Total_Spending <=5000 THEN 'Regular_Customer'
		 ELSE 'New_Customer'
	END customer_categories
	FROM customer_segment) t

GROUP BY customer_categories
ORDER BY Total_Customers DESC
