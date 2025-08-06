create database pizza_sales_analysis;

use pizza_sales_analysis;

drop table pizza_sales;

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

select * from pizza_sales;

select count(distinct order_id) as total_orders
from pizza_sales;

select sum(quantity) as total_pizza_sold 
from pizza_sales;

select sum(total_price) as total_revenue
from pizza_sales;

select pizza_category, count(order_id) as total_orders,
sum(quantity) as total_pizza_sold , sum(total_price) as total_revenue
from pizza_sales
group by pizza_category;

select pizza_name, count(order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders desc
limit 5;

select pizza_name, count(order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders asc
limit 5;

select pizza_name, sum(quantity) as total_pizza_sold
from pizza_sales
group by pizza_name
order by total_pizza_sold desc
limit 5;

select pizza_name, sum(quantity) as total_pizza_sold
from pizza_sales
group by pizza_name
order by total_pizza_sold asc
limit 5;

select pizza_name, sum(total_price) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue desc
limit 5;

select pizza_name, sum(total_price) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue asc
limit 5;

select monthname(order_date) as order_month, count( distinct order_id) as total_orders,
sum(quantity) as total_pizza_sold, sum(total_price) as total_revenue
from pizza_sales
group by order_month
order by total_orders desc;

select dayname(order_date) as order_day , count( distinct order_id) as total_orders,
sum(quantity) as total_pizza_sold, sum(total_price) as total_revenue
from pizza_sales
group by order_day
order by total_orders desc;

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