select * from customers;

#Q1. Count all customer records.
select count(*) as total_customers
from customers;

#Q2. Count distinct CustomerKey values.
select 
count(distinct CustomerKey) as unique_customers
from customers;

#Q3. Check for duplicate customer keys.
select 
CustomerKey,
count(*) as key_count
from customers
group by CustomerKey
having count(*) >1
order by key_count desc;

#Q4. Count customers by gender.
select 
Gender,
count(*) as total_customers
from customers
group by Gender
order by total_customers;

#Q5. Calculate the percentage of customers in each gender category.
select 
Gender,
count(*) as total_customers,
round(count(*)*100.0 / (select count(*) from customers),2) as percentage
from customers
group by Gender
order by percentage;

#Q6. Count customers by country.
select
Country,
count(*) as total_customers
from customers
group by Country
order by total_customers;

#Q7. Find the top 5 countries by customer count.
select
Country,
count(*) as total_customers
from customers
group by Country
order by total_customers desc
limit 5;

#Q8. Count customers by continent.
select
continent,
count(*) as total_customer
from customers
group by Continent
order by total_customer;

#Q9. Calculate the percentage of customers in each continent.
select
Continent,
count(*) as total_customer,
round(count(*)*100.0/(select count(*) from customers),2) as percentage
from customers
group by Continent
order by percentage;

#Q10. Count customers by state.
select
State,
count(*) as total_customer
from customers
group by State
order by total_customer desc;

#Q11. Find the top 10 cities by customer count.
select
City,
count(*) as total_customer
from customers
group by City
order by total_customer desc limit 10;

#Q12. Count customers with missing State Code values.
select
count(*) as customer_missing_code
from customers
where `State Code` is null;

select 
CustomerKey,
Name,
City,
State,
`State Code`
from customers
where `State Code` is null;

#Q13. Count customers by birth year.
select
year(Birthday) as birth_year,
count(*) as total_customer
from customers
where Birthday is not null
group by year(Birthday)
order by birth_year;

#Q14. Calculate the average customer age.
select
round(avg(timestampdiff(year,Birthday,curdate())),2) as avg_customer_age
from customers
where Birthday is not null;

#Q15. Find the minimum and maximum customer age.
select
min(timestampdiff(year,Birthday,curdate())) as min_age,
max(timestampdiff(year,Birthday,curdate())) as min_age
from customers
where Birthday is not null;

#Q16. Group customers into age bands: under 30, 30–44, 45–59, and 60+.
select 
	case 
    when timestampdiff(year,Birthday,curdate()) <30
    then 'Under 30'
    when timestampdiff(year,Birthday,curdate()) between 30 and 40
    then '30-44'
    when timestampdiff(year,Birthday,curdate()) between 45 and 59
    then '45-59'
    else '60+'
    end as age_band,
	count(*) as total_customer
from customers
where Birthday is not null
group by age_band
order by
	case age_band
    when 'Under 30' then 1
    when '30-40' then 2
    when '45-59' then 3
    when '60+' then 4
    end;
    

#Q17.Find the five youngest customers using their birth dates.
select 
CustomerKey,
Name,
Birthday,
timestampdiff(year,Birthday,curdate()) as age
from customers
where Birthday is not null
order by Birthday desc
limit 5;

#Q18. Find the five oldest customers using their birth dates.
select 
CustomerKey,
Name,
Birthday,
timestampdiff(year,Birthday,curdate()) as age
from customers
where Birthday is not null
order by Birthday
limit 5;

#Q19. Count customers by country and gender
select 
Country,
Gender,
count(*) as total_customers
from customers
group by Country,Gender
order by Country,Gender;

#Q20. Count customers by continent and gender.
select 
Continent,
Gender,
count(*) as total_customers
from customers
group by Continent,Gender
order by Continent,Gender;

#Q21.  Find the top 10 states by customer count.
select 
State,
count(*) as total_customers
from customers
group by State
order by total_customers desc
limit 10;

#Q22. Count customers with missing City values.
select
count(*) as missing_city_values
from customers
where City is null;

#Q23. Count customers with missing Country values.
select
count(*) as missing_country_values
from customers
where Country is null;

