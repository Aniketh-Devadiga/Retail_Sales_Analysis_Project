CREATE DATABASE project_2;
USE project_2;

CREATE TABLE retail_sales (
    transaction_id INT,
    date DATE,
    customer_id INT,
    gender VARCHAR(10),
    age INT,
    product_category VARCHAR(50),
    quantity INT,
    price_per_unit FLOAT,
    total_amount FLOAT
);

ALTER TABLE retail_sales
CHANGE `Transaction ID` transaction_id INT,
CHANGE `Date` date DATE,
CHANGE `Customer ID` customer_id VARCHAR(20),
CHANGE `Gender` gender VARCHAR(10),
CHANGE `Age` age INT,
CHANGE `Product Category` product_category VARCHAR(50),
CHANGE `Quantity` quantity INT,
CHANGE `Price per Unit` price_per_unit FLOAT,
CHANGE `Total Amount` total_amount FLOAT;


ALTER TABLE retail_sales
ADD COLUMN age_group VARCHAR(50);

UPDATE retail_sales
SET age_group = CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 60 THEN '46-60'
    ELSE '60+'
END
WHERE id>0;

ALTER TABLE  retail_sales ADD COLUMN sales_day VARCHAR(20);
UPDATE retail_sales 
SET sales_day=DAYNAME(date)
WHERE id>0;

ALTER TABLE retail_sales ADD COLUMN profit DECIMAL(10,2)

UPDATE retail_sales 
SET profit = total_amount * 0.20
WHERE id>0;


Removing Duplicates
Adding Extra id column as PK to be unique key as transaction_id contains TEXT+num
ALTER TABLE retail_sales
ADD COLUMN id INT PRIMARY KEY AUTO_INCREMENT;

To view is there any duplicate
SELECT transaction_id, COUNT(*)
FROM retail_sales
GROUP BY transaction_id
HAVING COUNT(*) > 1;

Date Cleaning 
ALTER TABLE retail_sales ADD COLUMN sales_month varchar(20),
ADD COLUMN sales_year INT;

UPDATE retail_sales 
SET sales_month = MONTHNAME(date),
sales_year = year(date)
WHERE id>0;

Checking Null values
SELECT 
    SUM(CASE WHEN transaction_id IS NULL THEN 1 ELSE 0 END) AS null_transaction_id,
    SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END) AS null_date,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS null_customer_id,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS null_gender,
    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN product_category IS NULL THEN 1 ELSE 0 END) AS null_product_category,
    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS null_quantity,
    SUM(CASE WHEN price_per_unit IS NULL THEN 1 ELSE 0 END) AS null_price_per_unit,
    SUM(CASE WHEN total_amount IS NULL THEN 1 ELSE 0 END) AS null_total_amount
FROM retail_sales;
