-- create database and use 
create database sale_analysis_db;
use sale_analysis_db;

-- create table
CREATE TABLE sale (
    row_id INT,
    order_id VARCHAR(50),
    order_date VARCHAR(20),
    ship_date VARCHAR(20),
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2)
);

-- import table(csv) using path
USE sale_analysis_db;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sample_store.csv'
INTO TABLE sale
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

## Basic Sql Analysis

-- count rows
select count(*) as total_number_of_rows
from sale ;

-- describe 
describe sale;

-- total_sale
select 
round(sum(sales),2) as total_sale
from sale;

-- total_profit
select
round(sum(profit),0) as total_profit
from sale;

-- total_orders
select
count(order_id) as total_orders
from sale;

-- total_customers
select 
count(distinct(customer_id)) as total_customer
from sale;

-- top 10 rows
select * 
from sale
limit 10;

-- top 10 customer by sale
select
distinct(customer_name) ,
round(sum(sales),0) as total_sale
from sale
group by 1 
order by 2 desc
limit 10 ; 

-- unique category
select 
distinct(category) as category
from sale;

-- min , max & average sale 
select 
min(sales) as min_sale,
max(sales) as max_sale,
avg(sales) as avg_sale
from sale;
 
## Business sql Analysis

-- sales by region 
select 
region , 
round(sum(sales),0) as total_sales
from sale
group by 1
order by 2 desc;

-- profit by category 
select 
category, 
round(sum(profit),0) as total_profit
from sale
group by 1
order by 2 desc;

-- segment by sale 
select 
segment  , 
round(sum(sales),0) as total_sale
from sale
group by 1
order by 2 desc ;

-- top 10 valuable customers by sales
select 
customer_name , 
round(sum(sales),0) as total_sales
from sale
group by 1
order by 2 desc
limit 10;

-- top 10 product 
select 
product_name ,
round(sum(sales),0) as total_sale
from sale
group by 1
order by 2 desc
limit 10 ;

-- top state by sale 
SELECT
    state,
    ROUND(SUM(sales),2) AS total_sales
FROM sale
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- top cities by profit 
SELECT
    city,
    ROUND(SUM(profit),2) AS total_profit
FROM sale
GROUP BY city
ORDER BY total_profit DESC
LIMIT 10;

-- average discount by category
SELECT
    category,
    ROUND(AVG(discount),2) AS avg_discount
FROM sale
GROUP BY category;

-- total quantity by category
SELECT
    category,
    SUM(quantity) AS total_quantity
FROM sale
GROUP BY category
ORDER BY total_quantity DESC;

-- region by profit
SELECT
    region,
    ROUND(SUM(profit),2) AS total_profit
FROM sale
GROUP BY region
ORDER BY total_profit DESC;

## advance sql analysis

-- profit vs loss analysis
select 
case
when profit>0 then 'profit'
else 'loss'
end as status , 
count(*) as total_transaction
from sale
group by status
order by 2 desc;

-- category with sale greater than average
SELECT
    category,
    ROUND(SUM(sales),2) AS total_sales
FROM sale
GROUP BY category
HAVING SUM(sales) >
(
    SELECT AVG(sales)
    FROM sale
);

-- monthly sale trend 
SELECT
    MONTH(STR_TO_DATE(order_date,'%d-%m-%Y')) AS month_no,
    ROUND(SUM(sales),2) AS total_sales
FROM sale
GROUP BY month_no
ORDER BY month_no;



















 











