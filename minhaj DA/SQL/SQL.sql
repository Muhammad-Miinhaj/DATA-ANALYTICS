CREATE DATABASE company_db;
USE company_db;
# creat department table
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50) NOT NULL,
location VARCHAR(50)
);
# creat the employees table
CREATE TABLE employees(
employee_id  INT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(100),
hire_date DATE,
salary DECIMAL(10,2),
department_id INT,
manager_id INT,
FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
# creat the sales table
CREATE TABLE sales(
sale_id INT PRIMARY KEY,
employee_id INT,
sale_date DATE,
product_name VARCHAR(50),
amount DECIMAL(10,2),
foreign key (employee_id) references employees(employee_id)
);
# Insert sample data
insert into departments values
(1, 'Sales', 'Bengaluru'),
(2, 'Marketing', 'Mumbai'),
(3, 'IT', 'Hyderabadi'),
(4, 'HR','Chennai');

INSERT INTO employees VALUES
(101, 'Anil', 'Kumar', 'anil.kumar@corp.com', '2019-03-14', 55000, 1, NULL),
(102, 'Divya', 'Rao', 'divya.rao@corp.com', '2020-07-01', 55000, 1, 101),
(103, 'Rahul', 'Shah', 'rahul.shah@corp.com', '2018-01-22', 62000, 2, NULL),
(104, 'Meera', 'Nair', 'meera.nair@corp.com', '2021-11-05', 45000, 2, 103),
(105, 'Sanjay', 'Verma', 'sanjay.verma@corp.com', '2022-05-19', 51000, 3, NULL),
(106, 'Priya', 'Iyer', NULL, '2023-02-10', 47000, 3, 105),
(107, 'Arun', 'Das', 'arun.das@corp.com', '2024-01-15', 40000, 1, NULL);

INSERT INTO sales VALUES
(1001, 101, '2024-01-05', 'Laptop', 75000.00),
(1002, 102, '2024-01-08', 'Mouse', 500.00),
(1003, 103, '2024-01-10', 'Tablet', 32000.00),
(1004, 104, '2024-01-12', 'Monitor', 12000.00),
(1005, 101, '2024-02-01', 'Laptop', 78000.00),
(1006, 105, '2024-02-03', 'Keyboard', 250000.00),
(1007, 106, '2024-02-14', 'Monitor', 11500.00),
(1008, 102, '2024-03-01', 'Laptop', 76000.00);

# All column
select*from employees;

# select all columns
select*from employees;

# Specific columns
SELECT first_name, last_name, salary
FROM employees;

select product_name,amount from sales;

# employees eraning more than 5000
select first_name,last_name,salary from employees
where salary > 50000;

# employees in department 1,hired after 2019
select * from employees
where department_id=1
and hire_date > '2019-12-31';

# pattern match: names starting with 'A'
select first_name from employees
where first_name like 'A%';

# pattern match: names stopping eith 'A'
select first_name from employees
where first_name like '%A';

# pattern match: names containing 'A'
select first_name from employees
where first_name like '%A%';

# multiple allowed values
select * from sales
where product_name in ('Laptop','Tablet');

# highest paid employees first 
select first_name,last_name,salary
from employees
order by salary desc;

# sort by department,then salary within department
select department_id, first_name, salary
from employees
order by department_id asc, salary desc;

# module 3 : group by ,having
# Total salary cost and headcount per department

select department_id,
count(*)  as employee_count,
sum(salary) as total_salary,
avg(salary) as avg_salary
from employees
group by department_id;

#  Total sales amount per product

select product_name,sum(amount) as total_revenue
from sales
group by product_name
order by total_revenue desc;

# Departments whose average salary exceeds 48000
select department_id,avg(salary) as avg_salary
from employees
group by department_id
having avg(salary) > 48000;

# Products with total revenue above 20000

select product_name, sum(amount) as total_revenue
from sales
group by product_name
having sum(amount) > 20000 ;

# module 4 :inner.left,right and full join

# INNER JOIN
select e.first_name,e.last_name,d.department_name
from employees e
inner join departments d
on e.department_id=d.department_id;

# LEFT JOIN
# All employees, with their sale details if a sale exist

select e.first_name,e.last_name,s.sale_id
from employees e
left join sales s 
on e.employee_id=s.employee_id;
  
  # Find employees with no recorded sales at all
  select e.employee_id,e.first_name,e.last_name
  from employees e
  left join sales s 
  on e.employee_id = s.employee_id
  where s.sale_id is null;
  
  # RIGHT JOIN
  # All departments, even ones with no employees yet
  select e.first_name,d.department_name
  from employees e
  right join departments d
  on e.department_id=d.department_id;
  
  # FULL JOIN (OUTER)
   # MySQL has no FULL JOIN keyword; simulate with UNION
   select e.first_name,e.last_name,e.email,d.department_name,d.location
   from employees e
   left join departments d
   on e.department_id=d.department_id
   union
    select e.first_name,e.last_name,e.email,d.department_name,d.location
   from employees e
   right join departments d
   on e.department_id=d.department_id;
   
   # module 5: Subqueries
   # scalar subquery
   # Show each employee's salary next to the company-wid
   
   select first_name,salary,
   (select avg(salary) from employees) as company_avg_salary
   from employees;
   
   # Subquery in WHERE
   #Employees who earn more than the average salary
   select first_name,last_name,salary
   from employees
   where salary >(select avg(salary) from employees);
   
   # Employees who have made at least one sale
   select first_name,last_name
   from employees
   where employee_id in (select distinct employee_id from sales);
 
# Correlated Subquery
# Employees earning more than the average salary in their OWN department

select e1.first_name,e1.department_id,e1.salary
from employees e1
where e1.salary > (
select avg(e2.salary) from employees e2
where e2.department_id = e1.department_id
);

#Subquery in FROM (Derived Table)
#Rank departments by total revenue using a derived table

select dept_totals.department_id,dept_totals.total_revenue
from(
select e.department_id,sum(s.amount) as total_revenue
from employees e
join sales s on e.employee_id=s.employee_id
group by e.department_id
)as dept_totals
order by dept_totals.total_revenue desc;


   
# module 6 window functions 
 #Running total of sales amount per employee, ordered by date
 
select employee_id,sale_date,amount,
sum(amount) over(
partition by employee_id
order by sale_date
) as running_total
from sales; 

# Row_Number()
# Number each employee's sales in date order
select employee_id,sale_date,amount,
row_number() over(
partition by employee_id
order by sale_date
)as sale_sequence
from sales;

# Rank() and dense_rank()
#Rank employees by salary, highest first

select first_name,salary,
rank() over (order by salary desc) as salary_rank,
dense_rank() over (order by salary desc) as salary_dense_rank
from employees;

# LAG() and LEAD()
# Compare each sale to the employee's previous sale

select employee_id,sale_date,amount,
lag(amount,1) over(
partition by employee_id order by sale_date
) as previous_sale_amount,
lead(amount,1) over(
partition by employee_id order by sale_date
) as next_sale_amount
from sales;


 # NTILE()  
  #Divide the employees into 4 salary groups (quartiles), from the highest salary to the lowest salary.
#Display the employee's name, salary, and the assigned salary group. 
   
select employee_id,
concat(first_name,' ',last_name) as employee_name,
salary,
ntile(4) over (order by salary desc) as salary_group
from employees;   

# Module 7: CASE WHEN, COALESCE, Date Functions
# Classify employees into salary bands

select first_name,salary,
case
   when salary >= 60000 then 'High'
   when salary >= 48000 then 'medium'
   else 'low'
   end as salary_band
from employees;

#  COALESCE - handling NULLs

# Show 'No Email' instead of NULL
select first_name,
coalesce(email,'No Email') as contact_email
from employees;

#Show manager ID; if NULL, show 0
select first_name,
coalesce(manager_id,0) as manager_or_zero
from employees;

# Date Functions: DATEDIFF and DATEADD

#  Days each employee has been with the company
select first_name,hire_date,
datediff(curdate(),hire_date) as days_employed
from employees;

#Add 90 days to hire_date to find end of probation
select first_name,hire_date,
date_add(hire_date,interval 90 day) as probation_end_date
from employees;



select first_name,hire_date,
date_add(curtime(),interval 3 hour) AS days_employed
from employees;