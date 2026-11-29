create database Medical_Insurance;
use Medical_Insurance;
show tables;

select * from insurance;

select count(*) as total_customers
from insurance;

# checking null values

select 
sum(age is null) as age_nulls,
sum(sex is null) as gender_nulls,
sum(bmi is null) as bmi_nulls,
sum(children is null)as children_nulls,
sum(smoker is null) as smoker_null,
sum(region is null) as region_nulls,
sum(charges is null) as charges_nulls
from insurance;

# check empty values
select
sum(age= '') as empty_age,
sum(gender='') as empty_gender,
sum(bmi= '') as empty_bmi,
sum(children= '') as empty_children,
sum(smoker= '') as empty_smoker,
sum(region= '') as empty_region,
sum(charges= '') as empty_charges
from insurance;


# find duplicates
select count(*)-count(distinct age,gender,bmi,children,smoker,region,charges)
as duplicates from insurance;

select age,gender,bmi,children,smoker,region,charges,count(*) as occurences
from insurance
group by age,gender,bmi,children,smoker,region,charges having count(*)>1;



# delet duplicates
with insurance_all as(
select age,
row_number() over(
partition by gender,bmi,children,smoker,charges
order by age
)as rn
from insurance
)
delete from insurance
where age in(select age from insurance_all where rn >1);

 set sql_safe_updates=0;
 
 # finding unique values
 
 select distinct charges
 from insurance;
 
 select gender,
 avg(age) as avg_age
 from insurance
 group by gender;
 
 select gender,
 min(bmi) as min_bmi,
 max(bmi) as max_bmi,
 round(avg(bmi),2) as avg_bmi
 from insurance
 group by gender;

select gender,
round(min(charges),2) as min_charges,
round(max(charges),2) as max_charges,
round(avg(charges),2) as avrg_charges
from insurance
group by gender;

alter table insurance
rename column sex to gender;

select * from insurance;
select gender ,
count(*) as customers,
round(avg(age),1) as avg_age,
max(age) as max_age,
min(age) as min_age
from insurance
group by gender;

# charges for smoker

select smoker,
count(*) as customers,
round(max(charges),2) as max_charge,
round(min(charges),2) as min_charge,
round(avg(charges),2) as avrg_charge
from insurance
group by smoker;


# smoker count

select count(*)  as number_of_smokers
from insurance
where smoker='yes';

select count(*)  as number_of_nonsmokers
from insurance
where smoker='no';

#charges by region

select region,
count(*) as customers,
round(max(charges),2) as max_charge,
round(min(charges),2) as min_charges,
round(avg(charges),2) as avg_charges
from insurance
group by region;

# average charges by children

select children,
count(*) as customers,
round(avg(charges),2) as avrage_charge
from insurance
group by children;

#charge by gender,children and region

select region,gender,children,
count(*) as customers,
round(avg(charges),2) as avg_charges
from insurance
group by region,gender,children
order by region,gender,children;

#top 10 customers

select age,gender,bmi,children,smoker,region,charges
from insurance
order by charges desc
limit 10;

# age by region and gender
select region,gender,
count(*) as customers,
round(avg(age),1) as avg_age,
min(age) as youngest,
max(age) as oldest
from insurance
group by region,gender
order by region,gender;


# avg age of smoker
select smoker,
count(*) as customers,
round(avg(age),1) as avg_age,
min(age) as youngest,
max(age) as oldest
from insurance
group by smoker;
#smoker bmi
select smoker,
count(*) as customers,
round(avg(bmi),2) as avg_bmi,
min(bmi) as min_bmi,
max(bmi) as max_bmi
from insurance
group by smoker;

#smoker by gender
select smoker,gender,
count(*) as customers
from insurance
group by gender,smoker
order by gender,smoker;

# smoker charges by gender
SELECT
    gender,
    smoker,
    COUNT(*)               AS customers,
    ROUND(AVG(charges), 2) AS avg_charges
FROM insurance
GROUP BY gender, smoker
ORDER BY gender, smoker;
# smoker by region
select smoker,region,
count(*) as customers
from insurance
group by smoker,region
order by smoker,region;

# bmi
select gender,bmi,
case
when bmi<= 18.5 then 'Underwieght'
when bmi<= 25 then 'Normal'
when bmi<= 30 then 'Overweight'
else 'obese'
end as bmi_catagory
from insurance;
# bmi charges
SELECT
    CASE
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi < 25   THEN 'Normal'
        WHEN bmi < 30   THEN 'Overweight'
        ELSE 'Obese'
    END                      AS bmi_category,
    COUNT(*)                 AS customers,
    ROUND(AVG(charges), 2)   AS avg_charges,
    ROUND(MIN(charges), 2)   AS min_charges,
    ROUND(MAX(charges), 2)   AS max_charges
FROM insurance
GROUP BY
    CASE
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi < 25   THEN 'Normal'
        WHEN bmi < 30   THEN 'Overweight'
        ELSE 'Obese'
    END
ORDER BY avg_charges DESC;


# max min insurance charge

select max(charges) as max_charge,
min(charges) as min_charges
from insurance;

SELECT
    CASE
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi < 25 THEN 'Normal'
        WHEN bmi < 30 THEN 'Overweight'
        ELSE 'Obese'
    END AS bmi_category,
    COUNT(*) AS customers,
    ROUND(AVG(charges), 2) AS avg_charges,
    ROUND(MAX(charges), 2) AS max_charges,
    ROUND(MIN(charges), 2) AS min_charges
FROM insurance
WHERE bmi IS NOT NULL
GROUP BY bmi_category
ORDER BY avg_charges DESC;


  SELECT
    CASE
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi < 25 THEN 'Normal'
        WHEN bmi < 30 THEN 'Overweight'
        ELSE 'Obese'
    END AS bmi_category,
    COUNT(*) AS customers,
    ROUND(AVG(charges), 2) AS avg_charges,
    ROUND(MAX(charges), 2) AS max_charges,
    ROUND(MIN(charges), 2) AS min_charges
FROM insurance
GROUP BY bmi_category
ORDER BY avg_charges DESC;


select region,
round(avg(bmi),2) as avg_bmi
from insurance
group by region;

select * from insurance
where charges >( select avg(charges)
from insurance
);

select age,gender,smoker,charges,
rank() over (order by charges desc) as customer_rank
from insurance
limit 10;


# smokers percentage

select
round(sum(smoker='yes') * 100.0/count(*),2) as smoker_percentage
from insurance;

# compare insurance charges
select
case 
when age <30 then 'young'
when age >50 then 'Middle age'
else 'senior'
end as age_group,
round(avg(charges),2) as average_charges
from insurance
group by age_group;



