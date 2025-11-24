# Retail Sales Analysis – SQL + Power BI Dashboard

## Project objective
Perform exploratory and business analytics on retail sales data using SQL (MySQL) and Power BI to deliver actionable insights for sales, marketing, and inventory decisions.

## Project structure
```
Retail_Sales_Analysis_Project/
│
├── dataset/
│   ├── retail_sales_raw.csv          # Raw exported data
│   ├── retail_sales_cleaned.csv      # Cleaned & transformed data used in Power BI
│
├── sql_queries/
│   ├── cleaning_queries.sql          # SQL scripts for cleaning & transforming data
│   ├── insights_queries.sql          # SQL queries used to generate business insights
│
├── powerbi_dashboard/
│   ├── Retail_Sales_Dashboard.pbix   # Power BI report file
│
└── images/
    ├── final_overview_dashboard.png  # Screenshot of the final dashboard
```

---

## Data cleaning summary (SQL)
All cleaning logic is in `sql_queries/cleaning_queries.sql`. In plain terms, I did the following:

- Removed duplicate transactions (based on transaction_id).
- Standardized and fixed date formats.
- Extracted useful date parts: sales_day, sales_month, sales_year.
- Created customer age groups using CASE WHEN.
- Calculated total_amount and profit (when cost is available).
- Standardized categorical fields such as product_category and gender.
- Exported the cleaned table to `retail_sales_cleaned.csv` for use in Power BI.

Example cleaning SQL (MySQL):
```sql
-- Create a cleaned table from the raw import table `retail_sales_raw`
CREATE TABLE retail_sales_cleaned AS
SELECT
  transaction_id,
  customer_id,
  product_id,
  product_category,
  -- Convert the order_date to a proper DATE (adjust format string if needed)
  STR_TO_DATE(order_date, '%Y-%m-%d') AS order_date,
  -- Extract date parts
  MONTH(STR_TO_DATE(order_date, '%Y-%m-%d')) AS sales_month,
  YEAR(STR_TO_DATE(order_date, '%Y-%m-%d')) AS sales_year,
  DAY(STR_TO_DATE(order_date, '%Y-%m-%d')) AS sales_day,
  quantity,
  price,
  COALESCE(cost, 0) AS cost,
  (quantity * price) AS total_amount,
  (quantity * price) - (quantity * COALESCE(cost, 0)) AS profit,
  age,
  CASE
    WHEN age IS NULL THEN 'Unknown'
    WHEN age BETWEEN 0 AND 17 THEN '0-17'
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 60 THEN '46-60'
    ELSE '60+'
  END AS age_group,
  gender,
  city,
  state,
  country
FROM retail_sales_raw
WHERE transaction_id IS NOT NULL;
```

Notes:
- Update the STR_TO_DATE format to match how dates are represented in your CSV (examples: '%d/%m/%Y', '%m/%d/%Y', or '%Y-%m-%d').
- Make sure `retail_sales_raw` is loaded into MySQL before running the cleaning script.

---

## Example insights queries
The analytics queries live in `sql_queries/insights_queries.sql`. Here are the representative queries used for the dashboard:

1) Month-wise sales:
```sql
SELECT
  sales_year,
  sales_month,
  SUM(total_amount) AS total_sales,
  SUM(profit) AS total_profit
FROM retail_sales_cleaned
GROUP BY sales_year, sales_month
ORDER BY sales_year, sales_month;
```

2) Best performing age groups:
```sql
SELECT age_group, SUM(total_amount) AS total_sales
FROM retail_sales_cleaned
GROUP BY age_group
ORDER BY total_sales DESC;
```

3) Product category performance:
```sql
SELECT product_category, SUM(total_amount) AS total_sales
FROM retail_sales_cleaned
GROUP BY product_category
ORDER BY total_sales DESC;
```

4) Day-of-week performance:
```sql
SELECT
  DAYNAME(order_date) AS day_of_week,
  SUM(total_amount) AS total_sales,
  COUNT(DISTINCT transaction_id) AS transactions
FROM retail_sales_cleaned
GROUP BY day_of_week
ORDER BY FIELD(day_of_week, 'Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday');
```

5) Gender split:
```sql
SELECT gender, SUM(total_amount) AS total_sales, COUNT(DISTINCT customer_id) AS customers
FROM retail_sales_cleaned
GROUP BY gender;
```

---

## Power BI dashboard features
The Power BI report (`powerbi_dashboard/Retail_Sales_Dashboard.pbix`) provides an at-a-glance view and lets you dig into details. Main elements include:

- KPI cards:
  - Total Sales
  - Total Profit
  - Average Order Value (Total Sales / Transactions)
  - Total Transactions
  - Total Customers

- Visuals:
  - Sales trend (month-year line chart)
  - Day-of-week sales bar chart
  - Sales by age group and gender (stacked/clustered bars)
  - Product category sales (bar chart or treemap)
  - Top products and top customers
  - Map visual showing geographic distribution (city/state/country)

- Interactivity:
  - Slicers for Year, Month, Product Category, Age Group, Gender
  - Drill-through to transaction-level details

- Best practices:
  - Use the cleaned CSV or connect Power BI directly to the MySQL database for scheduled refreshes.
  - Create calculated measures in Power BI for growth metrics and profit margin.

---

## Dashboard preview
(images/final_overview_dashboard.png)

---

## Key insights (example results)
These example findings come from the sample data. Run the queries on your dataset to get real results.

- Best age group: 46–60 years
- Best months: October, December, March
- Best categories: Clothing & Electronics
- Top days: Monday & Friday
- Gender split: Male 51% / Female 49%

Suggested actions:
- Focus marketing campaigns on the 46–60 age bracket.
- Run promotions to boost Sunday sales.
- Increase stock before peak months (Oct–Dec), especially for top categories.

---

## Tools used
- MySQL — Data cleaning, transformations, and analytics queries  
- Power BI — Dashboard creation and visualization  
- Excel — Quick checks and CSV previews  
- GitHub — Project documentation and version control