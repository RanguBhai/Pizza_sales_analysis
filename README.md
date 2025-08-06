# Pizza Sales Analysis

This repository contains SQL scripts and data analysis related to pizza sales from a fictional pizzeria. The goal is to extract meaningful business insights using MySQL queries and structured data.

# Contents

- `pizza_sales.csv` - The cleaned dataset containing pizza orders, with date and time in MySQL-ready format.
- `pizza_sales_analysis.sql` - SQL script to create the database, table, and run various analytical queries.
- `README.md` - This file.

# Database Setup

Run the following commands in MySQL:

```sql
CREATE DATABASE pizza_sales_analysis;
USE pizza_sales_analysis;

-- Create table with data types
create table pizza_sales (
pizza_id int,
order_id int,
pizza_name_id varchar(25),
quantity decimal,
order_date date,
order_time	time,
unit_price	decimal,
total_price	decimal,
pizza_size	varchar(5),
pizza_category	varchar(20),
pizza_ingredients varchar(125),
pizza_name varchar(75)
);

-- View all data
select * from pizza_sales;

-- Total Orders
select count(distinct order_id) as total_orders
from pizza_sales;

-- Total Pizzas Sold
select sum(quantity) as total_pizza_sold 
from pizza_sales;

-- Total Revenue
select sum(total_price) as total_revenue
from pizza_sales;

-- Performance by Pizza Category
select pizza_category, count(order_id) as total_orders,
sum(quantity) as total_pizza_sold , sum(total_price) as total_revenue
from pizza_sales
group by pizza_category;

-- Top 5 Pizzas by Orders
select pizza_name, count(order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders desc
limit 5;

-- Bottom 5 Pizzas by Orders
select pizza_name, count(order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders asc
limit 5;

-- Top 5 Pizzas by Quantity Sold
select pizza_name, sum(quantity) as total_pizza_sold
from pizza_sales
group by pizza_name
order by total_pizza_sold desc
limit 5;

-- Bottom 5 Pizzas by Quantity Sold
select pizza_name, sum(quantity) as total_pizza_sold
from pizza_sales
group by pizza_name
order by total_pizza_sold asc
limit 5;

-- Top 5 Pizzas by Revenue
select pizza_name, sum(total_price) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue desc
limit 5;

-- Bottom 5 Pizzas by Revenue
select pizza_name, sum(total_price) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue asc
limit 5;

-- Monthly Trend
select monthname(order_date) as order_month, count( distinct order_id) as total_orders,
sum(quantity) as total_pizza_sold, sum(total_price) as total_revenue
from pizza_sales
group by order_month
order by total_orders desc;

-- Day of Week Analysis
select dayname(order_date) as order_day , count( distinct order_id) as total_orders,
sum(quantity) as total_pizza_sold, sum(total_price) as total_revenue
from pizza_sales
group by order_day
order by total_orders desc;

-- Time of Day Segmentation
select case 
when hour(order_time) between 0 and 4 then "midnight" 
when hour(order_time) between 5 and 8 then "early mornging"
when hour(order_time) between 9 and 12 then "morning"
when hour(order_time) between 13 and 16 then "afternoon"
when hour(order_time) between 17 and 20 then "evening" 
else "night" end as time_segment, 
count( distinct order_id) as total_orders
from pizza_sales
group by time_segment
order by total_orders desc;
