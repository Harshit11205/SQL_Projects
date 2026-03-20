-- CREATING TABLE AND IMPORTING DATA 
CREATE TABLE retail_sales (
	transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender ENUM ('Male', 'Female'),
    age INT,
    category VARCHAR (100),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
)

-- DATA CLEANING

-- CHECKING NULL VALUES
SELECT * FROM retail_sales 
WHERE 
transactions_id IS NULL
OR
sale_date IS NULL
OR
sale_time IS NULL
OR 
customer_id IS NULL
OR 
gender IS NULL
OR
age IS NULL
OR
category IS NULL
OR
quantity IS NULL
OR
price_per_unit IS NULL
OR 
cogs IS NULL
OR
total_sale IS NULL;
-- No Null Values Found In The Dataset

-- DATA EXPLORATION

-- Calculating number of sales?
SELECT COUNT(*) AS Total_Sales FROM retail_sales;

-- Calculating number of unique customers?
SELECT COUNT(DISTINCT customer_id)  AS Unique_Customers FROM retail_sales;

-- Number of Product Category offered?
SELECT COUNT(DISTINCT category)  AS Category FROM retail_sales;

-- Number of customers defined with Age group?
SELECT age, COUNT(*) AS Age FROM retail_sales GROUP BY age WITH ROLLUP;


-- DATA ANALYSIS & BUSINESS KEY PROBLEMS

-- 1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'?
SELECT * FROM retail_sales WHERE sale_date = '2022-11-05';

-- 2. Write a SQL query to retrieve all transactions where the category is 'Clothing' in the month of Nov-2022?
SELECT category, SUM(quantity) FROM retail_sales WHERE category = 'Clothing'; -- Sum of quantity sold by Clothing Category
SELECT * FROM retail_sales WHERE category = 'Clothing' AND MONTH(sale_date) = '11' AND YEAR(sale_date) = '2022'; -- Transactions of Clothing Category in Month Of Novemeber,2022

-- 3. Write a SQL query to calculate the total sales (total_sale) for each category?
SELECT category, SUM(total_sale) AS Total_Sale FROM retail_sales GROUP BY category;

-- 4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category?
SELECT category, ROUND(AVG(age)) AS Average_Age FROM retail_sales WHERE category = 'Beauty';

-- 5. Write a SQL query to find all transactions where the total_sale is greater than 1000?
SELECT * FROM retail_sales WHERE total_sale >1000;

-- 6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category?
SELECT category, gender, COUNT(*) AS No_Of_Transactions FROM retail_sales GROUP BY gender, category;

-- 7. Write a SQL query to calculate the average sale for each month. Find out best selling month in each year?
SELECT Year(sale_date), Month(sale_date), 
ROUND(AVG(total_sale)) AS Average_Sales FROM retail_sales 
GROUP BY YEAR(sale_date), Month(sale_date) ORDER BY Year(sale_date), Month(sale_date) ASC; -- Average Sales Of Each Month By Year

SELECT * FROM (
SELECT Year(sale_date) AS Year, Month(sale_date) AS Month, ROUND(AVG(total_sale)) AS Total_Sales,
RANK() OVER (PARTITION BY Year(sale_date) ORDER BY ROUND(AVG(total_sale)) DESC ) AS Rnk
FROM retail_sales GROUP BY Year(sale_date), Month(sale_date) 
)Ranked_Sales WHERE Rnk = 1;   -- Ranking Highest Number of Average Sales By Each Month Of Year

-- 8. Write a SQL query to find the top 5 customers based on the highest total sales?
SELECT customer_id, SUM(total_sale) AS Total_Sales FROM retail_sales 
GROUP BY customer_id ORDER BY total_sales DESC LIMIT 5; -- Top 5 Customers by Highest Sales

-- 9. Write a SQL query to find the number of unique customers who purchased items from each category?
SELECT category, COUNT(DISTINCT(customer_id)) AS Unique_Customers FROM retail_sales GROUP BY category;

-- 10. Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)?
SELECT
	CASE
    WHEN HOUR(sale_time) < 12  THEN 'Morning'
    WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
    ELSE 'Evening'
END AS Shift,
	COUNT(*) AS number_of_orders
    FROM retail_sales
GROUP BY Shift;

-- 11. Find percentage contribution of each category to total sales?
SELECT category,
	SUM(total_sale) AS Total_Sale,
    ROUND((SUM(total_sale) * 100.0 / SUM(SUM(total_sale)) OVER()),2) AS percentage_contribution
FROM retail_sales
GROUP BY category;

-- End Of Project
