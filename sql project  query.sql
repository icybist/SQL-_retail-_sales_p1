-- SQl  retail sales analysis - P1
CREATE DATABASE sql_project_p2;


--create table
DROP TABLE IF EXISTS retail_sales ;
create table retail_sales
(
transactions_id	 INT primary key ,
sale_date	DATE,
sale_time	TIME,
customer_id	 INT,
gender	VARCHAR(15),
age	 INT,
category varchar(15),
quantiy	int,
price_per_unit	float,
cogs  float,
total_sale float
);



select * from retail_sales
limit 10


select  
      count (*) 
	  from retail_sales

select * from retail_sales
where  sale_time  is null 


-- data cleaning
select * from retail_sales
where 
    transactions_id is null
	or 
	sale_date is null
	or
	sale_time is null
	or 
	gender is null
	or 
	category is null
	or 
	quantiy is null
	or
	cogs is null
	or
	total_sale is null;


--

delete  from retail_sales
where 
    transactions_id is null
	or 
	sale_date is null
	or
	sale_time is null
	or 
	gender is null
	or 
	category is null
	or 
	quantiy is null
	or
	cogs is null
	or
	total_sale is null;


-- data exploration  

--- how many sales  we have ?

select  count (*) as total_sale from retail_sales

-- hwo manh unqiue  caustomr we haeb 
select  count ( distinct customer_id) as total_sale from retail_sales

select  distinct category  from retail_sales



-- data analysis  &  business key problem  and answer 


-- q1 


select * 
from  retail_sales
where sale_date = '2022-11-05';

---q2

select 
    category,
	sum(quantiy)
	from retail_sales
	where category = 'Clothing'
   group by 1;

SELECT
*
FROM retail_sales
WHERE 
category = 'clothing'

and 
 to_char (sale_date,'yyyy-mm') = '2022-11'
 and
  quantiy >=4


  SELECT *
FROM retail_sales
WHERE LOWER(category) = 'clothing'
  AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
  AND quantiy >= 4;
 

--- q 3
select 
category,
sum(total_sale)as net_sale,
count(*) as total_orders
from  retail_sales
group by 1

---q4 

select 
 round(avg(age),2)as avg_age
from retail_sales
where lower (category) = 'beauty'


----q5

select *from retail_sales
where total_sale > 1000

---q6

select
category,
gender,
count(*) as total_trans
from retail_sales
group 
by   
category,
gender
order by 1 



---q7


select 
year,
month,
avg_sale

from  
(
select 
extract (year from  sale_date) as year,
extract (Month from  sale_date) as month,
avg(total_sale) as avg_sale,
rank()  over (partition by extract(year from sale_date)order by avg (total_sale)desc) as rank
from retail_sales
group by 1 ,2 

)as  t1  
where rank =1
--order by 1  ,3 desc

---q8

select 

customer_id,
sum(total_sale)as  total_sales
from retail_sales
group by 1
order by 2 desc
limit 5


---q9

select* from retail_Sales


select 
category,
count(distinct customer_id) as  unique customer
from retail_sales
group by  category 



---q10

select * from  retail_Sales

with  hourly_sale
as(
select*,
case 
when extract ( hour from sale_time)<12 then 'morning'
when extract ( hour from sale_time) between 12 and 17 then  'afternooon'
else 'evening'
end  as  shift 
from retail_sales
) 
select
shift,
count(*) as total_orders
from hourly_sale
group by shift 


-- end of project 
