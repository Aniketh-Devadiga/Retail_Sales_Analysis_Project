Insight 1 - Which month had the highest sales?
SELECT sales_month AS Months,
SUM(total_amount) AS Highest_Sales
FROM retail_sales
GROUP BY Months
ORDER BY Highest_Sales DESC;

Insight 2 – Which product category makes the most money?
SELECT product_category AS Products,
SUM(total_amount) AS Total_sales
FROM retail_sales
GROUP BY Products
ORDER BY Total_sales DESC;

Insight 3 – Top 5 biggest transactions
SELECT 
    transaction_id, 
    customer_id, 
    total_amount
FROM retail_sales
ORDER BY total_amount DESC
LIMIT 5;

Insight 4 – Which age group spends the most?
SELECT age_group AS Age_group,
SUM(total_amount) AS Amount_spent
FROM retail_sales
GROUP BY Age_group
ORDER BY Amount_spent DESC; 

Insight 5 — Gender-wise Spending
SELECT gender,
SUM(total_amount) AS Total_sales,
COUNT(*) AS Total_transactions
FROM retail_sales
GROUP BY gender
ORDER BY Total_sales DESC;

Insight 6 — Customer Buying Frequency (Loyal Customers)
SELECT customer_id,
COUNT(*) AS Total_purchase,
SUM(total_amount) AS Total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY Total_purchase DESC limit 10;

Insight 7 — Average Order Value (AOV)
select AVG(total_amount) AS Avg_order_value
from retail_sales;

Insight 8 — Which Day of the Week Sells the Most?
SELECT sales_day,
SUM(total_amount) AS Total_sales
FROM retail_sales
GROUP BY sales_day
ORDER BY Total_sales DESC;

Insight 9 — Customer Retention / Repeat Purchases
SELECT customer_id,
COUNT(*) AS Total_orders
FROM retail_sales
GROUP BY customer_id
HAVING Total_orders>1
ORDER BY Total_orders DESC;

 Insight 10 — Sales Trend Over Time (Month + Year)
SELECT period,Total_sales
FROM(
SELECT CONCAT(sales_month,' ',sales_year) AS period,
SUM(total_amount) AS Total_sales,
sales_month,sales_year 
FROM retail_sales
GROUP BY sales_month,sales_year
) AS TEMP
ORDER BY sales_year,FIELD(sales_month,'January','February','March','April','May','June','July','August','September','October','November','December') ;

Insight 11 — Revenue Per Customer
SELECT customer_id,
ROUND(AVG(total_amount),2) AS Avg_spent,
SUM(total_amount) AS Total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY Total_sales DESC;

Insight 12 — Find Which Product Earns Maximum Profit
SELECT product_category,
SUM(profit) AS Total_profit
FROM retail_sales
GROUP BY product_category
ORDER BY Total_profit DESC;