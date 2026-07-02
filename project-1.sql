CREATE   TABLE retail_sale (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(50),
    quantiy INT default null ,
    price_per_unit DECIMAL(10,2) default null,
    cogs DECIMAL(10,2) default null,
    total_sale DECIMAL(10,2)default null
);
select * from retail_sale;
select count(*) from retail_sale;
SELECT *
FROM retail_sale
WHERE ï»¿transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantiy IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
   # DELETING NULL VALUES 
   SET SQL_SAFE_UPDATES = 0;
   delete from retail_sale
   WHERE ï»¿transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantiy IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
   ##data exploration
   #how many sales in table
   select count(*) as total_sales from retail_sale;
   #how many customer we have 
      select count(customer_id) as total_sales from retail_sale;
#how many unique  customer we have 
select count(distinct customer_id) as total_sales from retail_sale;
#how many catagories we have 
select count(distinct category) as total_sales from retail_sale;
#display the category
select distinct category from retail_sale;
##data analysis 
#write a sql query to retrive all columns for sales made on '2022-11-05'
select * from retail_sale where sale_date='2022-11-05';
##write a sql query to retrive all transactions where categoery is clothing  and quantity sold is more than10 in nov2022
SELECT category,SUM(quantiy) AS total_quantiy FROM retail_sale
WHERE category = 'Clothing'
  AND DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
GROUP BY 1;
##to display
SELECT *
FROM retail_sale
WHERE category = 'Clothing'
  AND DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
  AND quantiy >= 4;
  # to show all categories greater than 100 quantity
 SELECT category,sum(quantiy)
FROM retail_sale
where DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
group by category
HAVING sum(quantiy) >= 100;
##wrute a sql query to calculate the total sales for each category
select category,sum(total_sale)as sale,count(*) as orders from retail_sale
group by category;
# write a query to find avg age of customer who purchase item from beauty
select category,round(avg(age),2) from retail_sale where category='Beauty';
#write a sql query to find all transaction where total_sales is grather than 1000
select * from retail_sale  where total_sale>1000;
#sql query to find the total no of transactions (id) made by each gender in each category
select category, gender,  count(*)  as tans from retail_sale group by category, gender ;
# sql query to calculate the avg sale for each month,best selling month in each year
select * from  (#if i want only year,month,avg(total_sale) we can write
select year(sale_date) as year,month(sale_date) as month , avg(total_sale) as average , 
rank() over(partition by year(sale_date)  order by  avg(total_sale)  desc) as rnk
from retail_sale  group by 1,2 ) as t1 where rnk = 1; ##order by year, average desc =>instead of this we use rank 
#find top 5 customers based on highest total sales
select customer_id,total from(
select customer_id,sum(total_sale)as total, rank() over( order by sum(total_sale) desc)as rnk
  from retail_sale group by customer_id )as t2 where rnk<6;
#Q: find no of unique customers who purchased items from each category
select category,count(distinct customer_id) as unique_customer from retail_sale 
group by category 

