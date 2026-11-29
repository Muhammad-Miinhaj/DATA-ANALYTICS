use company_db;
CREATE TABLE employee_cleaning (
 employee_id INT PRIMARY KEY,
 first_name VARCHAR(50),
 department VARCHAR(50),
 salary DECIMAL(10,2)
);
INSERT INTO employee_cleaning VALUES
(101, ' Anil', 'Sales', 55000),
(102, 'Divya ', 'Marketing', 48000),
(103, ' Rahul ', 'Sales', 62000),
(104, 'Meera', 'IT', 45000),
(105, ' Anil ', 'Sales', 55000),
(106, 'Priya', 'IT', 47000);

select * from employee_cleaning;

#. DISTINCT - Unique Values from a Column
select distinct department
from employee_cleaning;

#. Cleaning Whitespace: TRIM, LTRIM, and RTRIM

select first_name  as original_name,
trim(first_name) as trim_result,
ltrim(first_name) as ltrim_result,
rtrim(first_name) as rtrim_result
from employee_cleaning;

#REPLACE() - Substituting Text

select department,
replace(department,'IT','Information Technology')
as department_full
from employee_cleaning;

# Removing Spaces Anywhere in a String :
select first_name,
replace(first_name,' ','')as no_space_at_all
from employee_cleaning;

# Setting Up: the sales_cleaning Table

CREATE TABLE sales_cleaning (
 sale_id INT PRIMARY KEY,
 employee_id INT,
 sale_date DATE,
 amount DECIMAL(10,2)
);
INSERT INTO sales_cleaning VALUES
(1001, 101, '2024-01-05', 75000),
(1002, 102, '2024-01-08', 500),
(1003, 103, '2024-01-10', 32000),
(1004, 101, '2024-01-05', 75000),
(1005, 104, '2024-01-12', 12000),
(1006, 101, '2024-01-05', 75000),
(1007, 105, '2024-02-03', 1500);


#  Finding Duplicate Rows with GROUP BY and HAVING

select employee_id,sale_date,amount,count(*) as occurences
from sales_cleaning
group by employee_id,sale_date,amount having count(*)>1;

#Count Total Number of Duplicate Values :
select count(*) - count(distinct employee_id,sale_date,amount)
as duplicates from sales_cleaning;

# Removing Duplicate Rows with a Window Function
with ranked_sales as(
select sale_id,
row_number() over(
partition by employee_id,sale_date,amount
order by sale_id
) as rn
from sales_cleaning
)
delete from sales_cleaning
where sale_id in(
select sale_id from ranked_sales where rn>1);

select * from sales_cleaning;

# Count NULL values
select count(*) as null_count
from sales_cleaning
where amount is null;

# Count NULL values for multiple columns:
select 
sum(employee_id is null) as employee_id_nulls,
sum(sale_date is null) as sale_date_nulls,
sum(amount is null) as amount_nulls
from sales_cleaning;

# Removing NULL values :
delete from sales_cleaning
where amount is null;

#Replace NULL with a fixed value 

update sales_cleaning
set amount = 0
where amount is null;

# Replace NULL only when displaying data / Temporary Replacement:
SELECT employee_id, COALESCE(amount, 0) AS amount
 FROM sales_cleaning;
 
# Replace NULL with the average :

update sales_cleaning
set amount =(select avg(amount) from sales_cleaning)
where amount is null; 

 set sql_safe_updates=0;