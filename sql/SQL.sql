create database da;
use da;
create table super_set(
Row_id int primary key auto_increment,
Order_id varchar(30) ,
Order_date date,
Ship_Date date,
Customer_id varchar(30),
Customer_Name varchar(30),
Segment varchar(20),
Country varchar(20),
City varchar(20),
State varchar(30),
Postal_code int,
Region varchar(20),
Product_id varchar(30),
Category varchar(20),
Sub_Category varchar(30),
Product_Name varchar(30),
Sales float,
Quality int,
Discount float,
Profit float
);

select * from super_set;

 alter table super_set
add column Ship_Mode varchar(30) after Ship_Date;

# Total rows and total sales 
select count(*) as total_rows, sum(round(Sales)) as Total_Sales from super_set;

#total sles for each catogery in data set

select Category,round(sum(Sales),2) as total_sales, round(sum(Profit)) as total_Profit from super_set
group by Category;

#total sale and total profit in each region
select Region, round(sum(Sales)) as Total_Sale,round(sum(Profit)) as Total_Profit from super_set
group by Region;

#top 5 Sub_Category by total sales
select Sub_Category,round(sum(Sales),2) as total_Sales from super_set
group by Sub_Category
order by total_Sales desc
limit 5;

#order has less profit

select Order_id,Product_id,Profit from super_set where Profit <0
order by Profit asc;

#total sales by monthly
select date_format(Order_date,"%Y-%M") as Monthly,round(sum(Sales)) as total_Sales from super_set
group by date_format(Order_date,"%Y-%M")
order by date_format(Order_date,"%Y-%M") asc;

# top 5 coustomers 
select Customer_Name as customer, round(sum(Sales)) as sales from super_set
group by customer
order by sales desc
limit 5;

# which region generated highest profit and which region generates lowest
select Region as reg,round(sum(Profit)) as profit from super_set
group by reg
order by profit desc;

#which product was causing loss
select Order_id,Product_Name,round(Profit) from super_set where Profit<0
order by Profit asc;

#products causes huge loss
select Product_Name as p,round(Profit) as s from super_set where Profit<0
order by s ; 

#customer segment
select Segment,round(sum(Sales)) as total from super_set
group by Segment
order by total desc;

#which region has highest no.of orders
select Region,count(Quality) as total from super_set
group by Region
order by total desc;

#product generates higest
select Product_Name as pr, round(sum(Sales)) as total from super_set
group by pr
order by total desc;

#top 5 customers
select Customer_id,Customer_Name,round(sum(Profit),2) as total from super_set
group by Customer_id,Customer_Name
order by total desc
limit 5;

#top 5 products 
select Product_id,Product_Name,round(sum(Profit),2) as total from super_set
group by Product_id,Product_Name
order by total desc
limit 5;