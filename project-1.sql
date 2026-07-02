select min(ï»¿transactions_id), max(ï»¿transactions_id)from  retail_sales;
select count(*)as total_rows  from retail_sales;
select version();
show warnings;
show count(*) warnings;
SELECT COUNT(ï»¿transactions_id) FROM retail_sales;
drop table retail_sales;
select * from retail_sale where customer_id=1