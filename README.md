# Retail Sales Analysis
## Project Overview

**Project Title**: Retail Sales Analysis

**Level**: Beginner

**Database**: p1_retail_db 

This project is designed to demonstrate SQL skills and techniques typically used by data analysts to explore, clean, and analyze retail sales data. The project involves setting up a retail sales database, performing exploratory data analysis (EDA), and answering specific business questions through SQL queries. This project is ideal for those who are starting their journey in data analysis and want to build a solid foundation in SQL.

## Objectives

1. **Set up a retail sales database**: Create and populate a retail sales database with the provided sales data.
2. **Data Cleaning**: Identify and remove any records with missing or null values.
3. **Exploratory Data Analysis (EDA)**: Perform basic exploratory data analysis to understand the dataset.
4. **Business Analysis**: Use SQL to answer specific business questions and derive insights from the sales data.

## Project Structure

### 1. Database Setup
**Database Setup**
**Database Creation**: The project starts by creating a database named p1_retail_db.

**Table Creation**: A table named retail_sales is created to store the sales data. The table structure includes columns for transaction ID, sale date, sale time, customer ID, gender, age, product category, quantity sold, price per unit, cost of goods sold (COGS), and total sale amount.

```sql
CREATE DATABASE p1_retail_db;

CREATE TABLE retail_sales
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,	
    sale_time TIME,
    customer_id INT,	
    gender VARCHAR(10),
    age INT,
    category VARCHAR(35),
    quantity INT,
    price_per_unit FLOAT,	
    cogs FLOAT,
    total_sale FLOAT
);
```

### 2. Data Exploration & Cleaning

**1. Record Count**: Determine the total number of records in the dataset.

**2. Customer Count**: Find out how many unique customers are in the dataset.

**3. Category Count**: Identify all unique product categories in the dataset.

**4. Null Value Check**: Check for any null values in the dataset and delete records with missing data.

``` sql
SELECT COUNT(*) FROM retail_sales; -- Calculating no. of sales
SELECT COUNT(DISTINCT customer_id) FROM retail_sales; -- Calculating no. of unique customers
SELECT DISTINCT category FROM retail_sales; -- Calculating no. of products category offered
SELECT age, COUNT(*) AS Age FROM retail_sales GROUP BY age WITH ROLLUP; -- Calculating no. of customers defined with age group

SELECT * FROM retail_sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL; -- Checking for null values in dataset

DELETE FROM retail_sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL; -- Deleting null values
```

### 3. Data Analysis & Findings

The following SQL queries were developed to answer specific business questions:

#### 1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'

``` sql
SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05';
```

#### 2. Write a SQL query to retrieve all transactions where the category is 'Clothing' in the month of Nov-2022

``` sql
SELECT category, SUM(quantity) FROM retail_sales
WHERE category = 'Clothing'; -- Sum of quantity sold by Clothing Category
SELECT * FROM retail_sales
WHERE category = 'Clothing' AND MONTH(sale_date) = '11' AND YEAR(sale_date) = '2022'; -- Transactions Novemeber,2022
```

#### 3. Write a SQL query to calculate the total sales (total_sale) for each category

``` sql
SELECT category, SUM(total_sale) AS Total_Sale
FROM retail_sales
GROUP BY category;
```

#### 4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category

``` sql
SELECT category, ROUND(AVG(age)) AS Average_Age
FROM retail_sales
WHERE category = 'Beauty';
```

#### 5. Write a SQL query to find all transactions where the total_sale is greater than 1000

``` sql
SELECT * FROM retail_sales
WHERE total_sale >1000;
```

#### 6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category

``` sql
SELECT category, gender, COUNT(*) AS No_Of_Transactions
FROM retail_sales
GROUP BY gender, category;
```

#### 7. Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

``` sql
SELECT Year(sale_date), Month(sale_date), 
ROUND(AVG(total_sale)) AS Average_Sales FROM retail_sales 
GROUP BY YEAR(sale_date), Month(sale_date)
ORDER BY Year(sale_date), Month(sale_date) ASC; -- Average Sales Of Each Month By Year

SELECT * FROM (
SELECT Year(sale_date) AS Year, Month(sale_date) AS Month, ROUND(AVG(total_sale)) AS Total_Sales,
RANK() OVER (PARTITION BY Year(sale_date) ORDER BY ROUND(AVG(total_sale)) DESC ) AS Rnk
FROM retail_sales
GROUP BY Year(sale_date), Month(sale_date) 
)
Ranked_Sales WHERE Rnk = 1;   -- Ranking Highest Number of Average Sales By Each Month Of Year

```

#### 8. Write a SQL query to find the top 5 customers based on the highest total sales

``` sql
SELECT customer_id, SUM(total_sale) AS Total_Sales
FROM retail_sales 
GROUP BY customer_id
ORDER BY total_sales DESC LIMIT 5; -- Top 5 Customers by Highest Sales
```

#### 9. Write a SQL query to find the number of unique customers who purchased items from each category

``` sql
SELECT category, COUNT(DISTINCT(customer_id)) AS Unique_Customers
FROM retail_sales
GROUP BY category;
```

#### 10. Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)

``` sql
SELECT
	CASE
    WHEN HOUR(sale_time) < 12  THEN 'Morning'
    WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
    ELSE 'Evening'
END AS Shift,
	COUNT(*) AS number_of_orders
    FROM retail_sales
GROUP BY Shift;
```

#### 11. Find percentage contribution of each category to total sales

``` sql
SELECT category,
	SUM(total_sale) AS Total_Sale,
    ROUND((SUM(total_sale) * 100.0 / SUM(SUM(total_sale)) OVER()),2) AS percentage_contribution
FROM retail_sales
GROUP BY category;
```

## Findings

**1. Customer Demographics**: The dataset includes customers from various age groups, with sales distributed across different categories such as Clothing and Beauty.

**2. High-Value Transactions**: Several transactions had a total sale amount greater than 1000, indicating premium purchases.

**3. Sales Trends**: Monthly analysis shows variations in sales, helping identify peak seasons.

**4. Customer Insights**: The analysis identifies the top-spending customers and the most popular product categories.

## Reports

**1. Sales Summary**: A detailed report summarizing total sales, customer demographics, and category performance.

**2. Trend Analysis**: Insights into sales trends across different months and shifts.

**3. Customer Insights**: Reports on top customers and unique customer counts per category.

## Conclusion

This project serves as a comprehensive introduction to SQL for data analysts, covering database setup, data cleaning, exploratory data analysis, and business-driven SQL queries. The findings from this project can help drive business decisions by understanding sales patterns, customer behavior, and product performance.
