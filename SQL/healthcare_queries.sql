create database salesDB;

Use salesDB;


create table Orders(
Order_id varchar(20) primary key,
Order_Date date,
Customer_Name varchar(100),
Region varchar(100),
Product varchar(100),
Category varchar(100),
Quantity int,
Unit_price decimal(12,2),
Unit_cost decimal(12,2),
Sales decimal(14,2),
profit decimal(14,2)
);

use salesDB;

select count(*) from sales_data_analysis_dataset;

select count(*) from Orders;

describe sales_data_analysis_dataset;

drop table sales_data_analysis_dataset;

select * from Orders;

select sum(sales) as toatl_sales
from Orders;

select sum(Profit) as Total_Profit
from Orders;

select 
Region,
sum(Sales) as Total_sales
from Orders
group by Region
order by Total_Sales desc;


select 
Product,
sum(Sales) as Total_sales
from Orders
group by Product
order by Total_Sales desc 
limit 1;

select 
Customer_Name,
sum(Sales) as Total_sales
from Orders
group by Customer_Name
order by Total_Sales desc 
limit 5;

select 
month(Order_Date) as Sales_Month,
sum(Sales) as Total_sales
from Orders
group by month(Order_Date)
order by Sales_Month;

select 
Category,
sum(profit) as Total_Profit
from Orders
group by Category
order by Total_Profit desc;

select 
Product,
sum(Sales) as Total_sales
from Orders
group by Product
having sum(sales) > 100000;


select 
Product,
sum(Sales) as Total_sales,
sum(Profit) as Total_Profit,
sum(profit)*100.0/
nullif(sum(sales),0) as profit_percentage
from Orders
group by Product;

select * 
from Orders
where Quantity >5;