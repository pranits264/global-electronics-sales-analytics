use global;

show tables;

#Q1. Count the total rows in the sales table
select count(*) 
from sales;

#Count the unique order numbers
select count(distinct `Order Number`) as unique_orders
from sales;

#Q3. Count the unique customers who purchased products.
select count(distinct CustomerKey) as unique_customer
from sales;

#Q4. Find the earliest and latest order dates.
select 
	min(`Order Date`) as earliest_order_date,
    max(`Order Date`) as lates_order_date
from sales;

#Q5. Count sales rows for each year
select 
year(`Order Date`) as Year,
count(*) as total_sales
from sales
group by year(`Order Date`)
order by year;

#Q6. Calculate total quantity sold for each year.
select 
year(`Order Date`) as year,
sum(Quantity) as total_quantity
from sales
group by year(`Order Date`)
order by year;

#Q7. Calculate sales rows and quantity by month across all years.
select 
month(`Order Date`) as month_number,
monthname(`Order Date`) as monthname,
count(*) as total_sales,
sum(quantity) as total_quantity
from sales
group by month(`Order Date`),monthname(`Order Date`)
order by month_number;

#Q8. Calculate sales rows and quantity by year and month.
select
year(`Order Date`) as year,
month(`Order Date`) as month_number,
monthname(`Order Date`) as monthname,
count(*) as total_sales,
sum(quantity) as total_quantity
from sales
group by year(`Order Date`), month(`Order Date`),monthname(`Order Date`)
order by  year,month_number;

#Q9. Find the weekday with the most sales rows.
select 
dayname(`Order Date`) as day_name,
count(*) as total_sales
from sales
group by dayofweek(`Order Date`),dayname(`Order Date`)
order by total_sales desc;

#Q10. Calculate average quantity per sales row.
select
round(avg(Quantity),2) as avg_quantity
from sales;

#Q11. Calculate total quantity sold by currency code.
select
`Currency Code`,
sum(Quantity) as total_quantity
 from sales
 group by `Currency Code`
 order by total_quantity desc;
 
 #Q12. Count the unique products sold.
 select
 count(distinct ProductKey) as unique_products
 from sales;
 
 #Q13. Calculate total quantity sold for each product.
 select 
 ProductKey,
 sum(Quantity) as total_quantity
 from sales
 group by ProductKey
 order by total_quantity;
 
 #Q14. Find the top 10 products by quantity sold
 select 
 ProductKey,
 sum(Quantity) as Total_quantity
 from sales
 group by  ProductKey
 order by Total_quantity desc
 limit 10;
 
 #Q15. Find the 10 products with the fewest units sold.
select 
ProductKey,
sum(Quantity) as total_quantity
from sales
group by  ProductKey
order by total_quantity 
limit 10;

 #Q16. Calculate total quantity sold by store.
 select
StoreKey,
sum(Quantity) as total_quantity
from sales
group by StoreKey
order by Total_quantity desc;

#Q17. Find the top 10 customers by number of sales rows.
select 
CustomerKey,
count(*) as total_sales
from sales
group by CustomerKey
order by total_sales desc 
limit 10;

#Q18. Find the top 10 customers by total quantity purchased.
select 
CustomerKey,
sum(Quantity) as total_Quantity
from sales
group by CustomerKey
order by total_Quantity desc 
limit 10;

#Q19. Count sales rows for each currency code.
select 
`Currency Code`,
count(*) as total_sales
from sales
group by `Currency Code`
order by total_sales desc;

#Q20. Calculate average quantity per unique order for each year.
select
year(`Order Date`) as year,
count(distinct `Order Number`) as unique_order,
sum(Quantity) as total_Quantity,
round(sum(Quantity)/count(distinct `Order Number`),2) as avg_quantity_per_order
from sales
group by year(`Order Date`)
order by year;

#Q21. Count unique orders by year.
select
year(`Order Date`) as year,
count(distinct `Order Number`) as unique_orders
from sales
group by year(`Order Date`)
order by year;

#Q22. Count unique orders by month and year.
select
year(`Order Date`) as year,
month(`Order Date`) as month_number,
monthname(`Order Date`) as month_name,
count(distinct `Order Number`) as unique_orders
from sales
group by year(`Order Date`),month(`Order Date`),monthname(`Order Date`)
order by year,month_number;

#Q23. Count sales rows with missing delivery dates.
select
count(*) as missing_delivery_dates
from sales
where `Delivery Date` is null;

#Q24. Calculate delivery days for rows with valid order and delivery dates.
select 
`Order Date`,
`Order Number`,
`Delivery Date`,
datediff(`Delivery Date`,`Order Date`) as delivery_days
from sales
where `Order Date` is not null
and `Delivery Date` is not null;

#Q25. Group valid deliveries into 1–3, 4–5, 6–7, and 8+ day categories.
select
    case
        when DATEDIFF(`Delivery Date`, `Order Date`) between 1 and 3
            then '1-3 Days'
        when DATEDIFF(`Delivery Date`, `Order Date`) between 4 and 5
            then '4-5 Days'
        when DATEDIFF(`Delivery Date`, `Order Date`) between 6 and 7
            then '6-7 Days'
        when DATEDIFF(`Delivery Date`, `Order Date`) >= 8
            then '8+ Days'
    end as  delivery_category,
    count(*) as total_sales
from sales
where `Order Date` is not null
  and `Delivery Date` is not null
  and DATEDIFF(`Delivery Date`, `Order Date`) >= 1
group by Delivery_Category
order by
    case Delivery_Category
        when '1-3 Days' then 1
        when '4-5 Days' then 2
        when '6-7 Days' then 3
        when '8+ Days' then 4
    END;
