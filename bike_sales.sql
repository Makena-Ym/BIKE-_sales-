# view the data set(Exploratory analysis)
SELECT *
FROM bike_sales;

describe bike_sales;
# date column is a text type need to convert

#change date from text to datetime
#step 1
select `Date`,
   STR_to_DATE(`Date`,'%d-%m-%Y')
from bike_sales;

-- step 2
update bike_sales
set `Date`= str_to_date(`Date`,'%Y-%m-%d');

-- step 3
alter table bike_sales modify column `Date` DATE;

-- . Sales & Revenue Overview
-- What is the total revenue and total quantity sold per country?

select country, sum(Revenue) as total_revenue
from bike_sales 
group by country;


-- average profit by product category
select Product_Category, avg(profit) as avg_profit
from bike_sales
group by Product_Category;

### 3. Maximum and Minimum Unit Price by Sub Category  
SELECT sub_category, MAX(unit_price) AS max_price, MIN(unit_price) AS min_price
FROM bike_sales
GROUP BY sub_category;


### 4. Total Order Quantity by State  
SELECT state, SUM(order_quantity) AS total_orders
FROM bike_sales
GROUP BY state;


### 5. Total Profit by Year  
SELECT year, SUM(profit) AS total_profit
FROM bike_sales
GROUP BY year;


-- ### 6. Count of Orders Where Unit Cost is Above 500  
-- SELECT COUNT(*) AS high_cost_orders
-- FROM bike_sales
-- WHERE unit_cost > 500;

### 7. Average Revenue per Order for Customers Older than 30  
SELECT AVG(revenue) AS avg_revenue
FROM bike_sales
WHERE customer_age > 30;

### 8. Total Sales and Profit by Month  

SELECT `month`, SUM(order_quantity) AS total_quantity, SUM(profit) AS total_profit
FROM bike_sales
GROUP BY `month`
ORDER BY `month`;


### 9. List of Products Sold in the “Mountain Bikes” Sub Category  
SELECT DISTINCT product
FROM bike_sales
WHERE sub_category = 'Mountain Bikes';

### 10. Sales Trend: Total Revenue per Day  
SELECT `date`, SUM(revenue) AS daily_revenue
FROM bike_sales
GROUP BY `date`
ORDER BY `date`;


### 11. Average Unit Price per Product  
SELECT product, AVG(unit_price) AS avg_unit_price
FROM bike_sales
GROUP BY product;

### 12. Top 5 Products by Total Profit  
SELECT product, SUM(profit) AS total_profit
FROM bike_sales
GROUP BY product
ORDER BY total_profit DESC
LIMIT 5;

### 13. Total profit by Country and Year  
SELECT country, year, SUM(profit) AS total_profit
FROM bike_sales
GROUP BY country, year
ORDER BY country, year;


-- ### 14. Orders Placed on Weekends  
-- *Question:* How many orders were placed on weekends (assuming day column contains weekday names)?  
-- step 1
select dayname(`Date`) as day_name
from bike_sales;

-- step 2
alter table bike_sales
add column dayname varchar(10);

-- step 3
update bike_sales
set DAYNAME = dayname(`Date`);

SELECT `dayname`,COUNT(*) AS weekend_orders
FROM bike_sales
group by `dayname`
having`dayname` IN ('Saturday', 'Sunday');


### 15. Month with Highest Revenue  
-- *Question:* Which month had the highest total revenue?  
-- sql
SELECT month, SUM(revenue) AS total_revenue
FROM bike_sales
GROUP BY month
ORDER BY total_revenue DESC
LIMIT 1;

-- ### 16. Average Customer Age Buying Each Product Category  
-- *Question:* What is the average customer age for each product category?  
-- sql
SELECT product_category, AVG(customer_age) AS avg_customer_age
FROM bike_sales
GROUP BY product_category;

### 17. Daily Moving Average of Revenue (3-day window)  
-- *Question:* Calculate 3-day moving average of revenue over time.  
-- sql
SELECT date, 
       AVG(daily_revenue) OVER (ORDER BY date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg_revenue
FROM (
    SELECT date, SUM(revenue) AS daily_revenue
    FROM bike_sales
    GROUP BY date
) sub;


-- ### 1. Number of Orders by Customer Age Group (<20, 20-40, >40)  
-- *Question:* Count number of orders by customer age groups.  
SELECT 
    (CASE 
        WHEN customer_age < 20 THEN "below 20"
        WHEN customer_age BETWEEN 20 AND 40 THEN 'between 20 and 40'
        ELSE 'over 40'
     END )AS age_group,
COUNT(*) AS order_count
FROM bike_sales
GROUP BY age_group;


-- ### 19. Number of Orders by Customer Age Group (<20, 20-40, >40)  
-- -- *Question:* Count number of orders by customer age groups.  
-- -- sql
-- SELECT 
--     CASE 
--         WHEN customer_age < 20 THEN '<20'
--         WHEN customer_age BETWEEN 20 AND 40 THEN '20-40'
--         ELSE '>40'
--     END AS age_group,
-- COUNT(*) AS order_count
-- FROM bike_sales
-- GROUP BY age_group;


-- ### 18. Profit Margin per Product (Profit ÷ Revenue)  
-- *Question:* Calculate profit margin percentage for each product.  
SELECT product, 
       SUM(profit) AS total_profit, 
       SUM(revenue) AS total_revenue,
       ceiling((SUM(profit) * 100.0 / NULLIF(SUM(revenue), 0))) AS profit_margin_percentage
FROM bike_sales
GROUP BY product;

-- ### 20. Total Revenue and Profit by Product Category and State  
-- *Question:* What are the total revenue and total profit by product category in each state?  
SELECT product_category, state, SUM(revenue) AS total_revenue, SUM(profit) AS total_profit
FROM bike_sales
GROUP BY product_category, state
ORDER BY product_category, state;



























-- Which product categories contribute the top 80% of revenue (Pareto analysis)?
-- . Sales & Revenue Overview
-- What is the total revenue and total quantity sold per country?

-- Which month/year combination has the highest aggregate sales?