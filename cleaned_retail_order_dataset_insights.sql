create database orders_analysis;
use orders_analysis;

select* from orders_cleaned_Dataset;

#find top 10 highest revenue generating products.
select product_id, round(sum(sale_price), 2) as sales from orders_cleaned_dataset
group by product_id
order by sales desc
limit 10;

#find top 5 highest selling products in each region
SELECT *
FROM (
    SELECT region,
           product_id,
           round(SUM(sale_price),0) AS sales,
           RANK() OVER (PARTITION BY region ORDER BY SUM(sale_price) DESC) AS rnk
    FROM orders_cleaned_dataset
    GROUP BY region, product_id
) t
WHERE rnk <= 5;

#find month over month growth comparison for 2022 and 2023 sales eg : jan 2022 vs jan 2023
WITH monthly_sales AS (
    SELECT 
        YEAR(order_date) AS order_year,
        MONTH(order_date) AS order_month,
        round(SUM(sale_price),2) AS total_sales
    FROM orders_cleaned_dataset
    WHERE YEAR(order_date) IN (2022, 2023)
    GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT 
    order_month,
    SUM(CASE WHEN order_year = 2022 THEN total_sales ELSE 0 END) AS sales_2022,
    SUM(CASE WHEN order_year = 2023 THEN total_sales ELSE 0 END) AS sales_2023
FROM monthly_sales
GROUP BY order_month
ORDER BY order_month;

#for each category which month had highest sales
WITH monthly_sales AS (
    SELECT 
        category,
        DATE_FORMAT(order_date, '%Y-%m') AS order_year_month,
        round(SUM(sale_price),2) AS sales
    FROM orders_cleaned_dataset
    GROUP BY category, order_year_month
)
SELECT category, order_year_month, sales
FROM monthly_sales
WHERE (category, sales) IN (
    SELECT category, MAX(sales)
    FROM monthly_sales
    GROUP BY category
);

#Calculate profit growth by sub-category (2023 vs 2022)
SELECT 
    t23.sub_category,
    t22.total_profit_2022,
    t23.total_profit_2023,
    round((t23.total_profit_2023 - t22.total_profit_2022),2) AS profit_growth
FROM 
    (SELECT sub_category, round(SUM(profit),2) AS total_profit_2023
     FROM orders_cleaned_dataset
     WHERE YEAR(order_date) = 2023
     GROUP BY sub_category) as t23
INNER JOIN 
    (SELECT sub_category, round(SUM(profit),2) AS total_profit_2022
     FROM orders_cleaned_dataset
     WHERE YEAR(order_date) = 2022
     GROUP BY sub_category) as t22
ON t23.sub_category = t22.sub_category
ORDER BY profit_growth DESC
;
