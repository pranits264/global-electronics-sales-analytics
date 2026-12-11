select * from products;
describe products;

#Q1. Count all product records.
select count(*) as Total_products
from products;

#Q2. Count distinct ProductKey values.
select count(distinct ProductKey)
from products;

#Q3. Check for duplicate product keys.
select
ProductKey,
count(*) as duplicate_count
from products
group by ProductKey
having count(*) > 1;

#Q4. Count products by category
select
count(distinct category) as Total_caetegory
from products;

select distinct category
from products;

#Q5. Calculate the percentage of products in each category.
select
Category,
count(*) as total_products,
round(count(*)*100.0/(select count(*) from products),2) as percentage
from products
group by Category
order by percentage desc;

#Q6. Find the most common brand 
select
Brand,
count(*) as total_products
from products
where Brand is not null
group by Brand
order by total_products desc
limit 10;

#Q7. Find the minimum and maximum unit price.
select
min(`Unit Price USD`) as min_unit_price,
max(`Unit Price USD`) as maz_unit_price
from products;

#Q8. Calculate the average unit price.
select
round(avg(`Unit Price Usd`),2) as avg_unit_price
from products;

#Q9. Find the top 10 products by unit price.
select
ProductKey,
`Product Name`,
Brand,
Category,
`Unit Price USD`
from products
where `Unit Price USD` is not null
order by `Unit Price USD` desc
limit 10;

#Q10. Find the 10 products with the lowest unit price.
select
ProductKey,
`Product Name`,
Brand,
Category,
`Unit Price USD`
from products
where `Unit Price USD` is not null
order by `Unit Price USD`
limit 10;

#Q11. Calculate the average unit price by category.
select
Category,
round(avg(`Unit Price USD`),2) as avg_unit_price
from products
group by Category
order by avg(`Unit Price USD`);

#Q12. Find the category with the highest average unit price.
select
Category,
round(avg(`Unit Price USD`),2) as avg_unit_price
from products
group by Category
order by avg(`Unit Price USD`) desc 
limit 1;

#Q13. Find the category with the lowest average unit price.
select
Category,
round(avg(`Unit Price USD`),2) as avg_unit_price
from products
group by Category
order by avg(`Unit Price USD`)
limit 1;

#Q14. Calculate the average unit cost.
select
round(avg(`Unit Cost USD`),2) as avg_unit_cost
from products;

#Q15. Find the top 10 products by unit cost.
select 
ProductKey,
`Product Name`,
Brand,
Category,
`Unit Cost USD`
from products
where `Unit Cost USD` is not null
order by `Unit Cost USD` desc
limit 10;


#Q16. Calculate average unit cost by category.
select
Category,
round(avg(`Unit Cost USD`),2) as avg_unit_cost
from products
group by Category
order by avg_unit_cost desc;

#Q17. Calculate average unit price minus unit cost by category.
select 
Category,
round(avg(`Unit Price USD`-`Unit Cost USD`),2) as avg_price_cost_diff
from products
where `Unit Price USD` is not null
and `Unit Cost USD` is not null
group by Category
order by avg_price_cost_diff;

#Q18. Calculate the difference between unit price and unit cost for each product.
select 
ProductKey,
`Product Name`,
Brand,
Category,
`Unit Price USD`,
`Unit Cost USD`,
round(`Unit Price USD` - `Unit Cost USD`,2) as price_cost_diff
from products
where `Unit Price USD` is not null
and `Unit Cost USD` is not null
order by price_cost_diff ;

#Q19. Calculate the percentage margin for each product where price is positive.
select 
ProductKey,
`Product Name`,
Brand,
Category,
`Unit Price USD`,
`Unit Cost USD`,
round((`Unit Price USD`-`Unit Cost USD`)/`Unit Price USD`*100,2) as margin_pct
from products
where `Unit Price USD` >0
and `Unit Cost USD` is not null
order by margin_pct desc;

#Q20. Find the top 10 products by percentage margin.
select 
ProductKey,
`Product Name`,
Brand,
Category,
`Unit Price USD`,
`Unit Cost USD`,
round((`Unit Price USD`-`Unit Cost USD`)/`Unit Price USD`*100,2) as margin_pct
from products
where `Unit Price USD` >0
and `Unit Cost USD` is not null
order by margin_pct desc limit 10;

#Q21. Find the 10 products with the lowest percentage margin.
select 
ProductKey,
`Product Name`,
Brand,
Category,
`Unit Price USD`,
`Unit Cost USD`,
round((`Unit Price USD`-`Unit Cost USD`)/`Unit Price USD`*100,2) as margin_pct
from products
where `Unit Price USD` >0
and `Unit Cost USD` is not null
order by margin_pct limit 10;

#Q22. Count products with missing names or descriptions.
select
ProductKey, 
`Product Name`
from products
where `Product Name` is null;

#Q23. Count products with missing category values
select
ProductKey, 
Category
from products
where Category is null;

#Q24. Count products with missing or invalid prices and costs.
select 
count(*) as Total_products,
sum( case
		when `Unit Price USD` is null
			or `Unit Price USD` <= 0
        then 1 else 0
end) as missing_or_invalid_price,
sum(case
		when `Unit Cost USD` is null
			or `Unit Cost USD` <= 0
        then 1 else 0
end) as missing_or_invalid_Cost
from products;


#Q25. Summarize average price, average cost, and product count by category
select 
Category,
count(*) as total_products,
round(avg(`Unit Price USD`),2) as avg_price,
round(avg(`Unit Cost USD`),2) as avg_cost
from products
group by Category
order by avg_price desc;
