select * from exchange_rates;

#Q1. Count all exchange-rate records.
select 
count(*) as total_exchange_rate
from exchange_rates;

#Q2. Count distinct currency codes.
select 
count(distinct Currency) as unique_currency_code
from exchange_rates;

#Q3. Count records for each currency.
select 
Currency,
count(*) as total_record
from exchange_rates
group by Currency
order by total_record desc;

#Q4. Find the earliest and latest exchange-rate dates.
select
min(Date) as earliest_rate,
max(Date) as latest_rate
from exchange_rates;

#Q5. Check for duplicate date-and-currency combinations.
select 
Date,
Currency,
count(*) as record_count
from exchange_rates
group by Date,Currency
having count(*) >1
order by record_count;

#Q6. Find missing dates or currency codes.
select *
from exchange_rates
where Date is null
and Currency is null;

#Q7. Calculate the minimum exchange rate by currency.
select 
Currency,
min(Exchange) as min_exchange
from exchange_rates
group by currency
order by Currency;

#Q8. Calculate the maximum exchange rate by currency.
select 
Currency,
max(Exchange) as max_exchange
from exchange_rates
group by currency
order by Currency;

#Q9. Calculate the average exchange rate by currency.
select 
Currency,
round(avg(Exchange),2) as avg_exchange
from exchange_rates
group by currency
order by Currency;

#Q11. Find the most recent exchange rate for each currency.
select
Currency,
Date,
exchange
from(
	select 
    currency,
	date,
	exchange,
    row_number() over(partition by Currency order by Date desc)
    as rn
    from exchange_rates
    where Date is not null
    ) as ranked_rates
where rn =1 
order by Currency;

#Q12. Find the earliest exchange rate for each currency.
select
Currency,
Date,
exchange
from(
	select 
    currency,
	date,
	exchange,
    row_number() over(partition by Currency order by Date)
    as rn
    from exchange_rates
    where Date is not null
    ) as ranked_rates
where rn =1 
order by Currency;

#Q13. List exchange rates for 2020-01-01.
select
Exchange
from exchange_rates
where Date ='2020-01-01';

#Q14. Compare exchange rates across currencies on a selected date.
select 
Date,
Currency,
Exchange 
from exchange_rates
where date = '2020-01-01'
order by Currency;

#Q15. Calculate the difference between maximum and minimum rate by currency.
select 
currency,
min(Exchange) as min_rate,
max(Exchange) as max_rate,
round(max(exchange) - min(Exchange),2) as rate_diff
from exchange_rates
group by Currency
order by Currency;

#Q16. Calculate the percentage change between earliest and latest available rates.
with ranked_rates as (
	select 
		Currency,
		Date,
		Exchange,
		row_number() over(partition by Currency order by Date asc) as first_rank,
		row_number() over(partition by Currency order by Date desc) as last_rank
		from exchange_rates
		where date is not null
		and Currency is not null
        and Exchange is not null
),
rate_summary as (
	select
		currency,
		max(case when first_rank = 1 then Date end) as earliest_date,
		max(case when first_rank = 1 then Exchange end) as earliest_rate,
		max(case when last_rank = 1 then date end) as latest_date,
		max(case when last_rank = 1 then Exchange end) as latest_rate
		from ranked_rates
		group by Currency
)
select
	Currency,
	earliest_date,
	earliest_rate,
	latest_date,
	latest_rate,
	round(((latest_rate-earliest_rate)/ earliest_rate)*100,2) as percentage
from rate_summary
order by Currency;


#Q17. Find currencies with the highest average exchange rate.
select 
Currency,
round(avg(Exchange),2) as avg_exchange
from exchange_rates
group by Currency
order by avg_exchange desc limit 1;

#Q18. Find currencies with the lowest average exchange rate.
select 
Currency,
round(avg(Exchange),2) as avg_exchange
from exchange_rates
group by Currency
order by avg_exchange limit 1;

#Q19. Calculate monthly average exchange rates by currency
select
Currency,
YEAR(Date) AS year,
month(Date) as month,
round(avg(Exchange),2) as avg_exchange 
from exchange_rates
group by Currency,year,month
order by Currency,year,month;


# Q20. Calculate yearly average exchange rates by currency.
select
Currency,
YEAR(Date) AS year,
round(avg(Exchange),2) as avg_exchange 
from exchange_rates
group by Currency,year
order by Currency,year;

#Q21. Find the month with the highest average rate for each currency.
with monthly_rates as (
	select
	Currency,
	YEAR(Date) AS year,
	month(Date) as month,
	round(avg(Exchange),2) as avg_exchange 
	from exchange_rates
	group  by 
	currency,
    year,
    month),
ranked_month as (
	  SELECT
        `Currency`,
        year,
        month,
        avg_exchange,
        row_number() over(partition by Currency order by avg_exchange desc, year desc,month desc) as rn 
        from monthly_rates)
select 
	currency,
    year,
    month,
    round(avg_exchange,2) as highest_monthly_avg_exchange
from ranked_month
where rn = 1 
order by Currency;

#Q22. Find the month with the lowest average rate for each currency.
with monthly_rates as (
	select
	Currency,
	YEAR(Date) AS year,
	month(Date) as month,
	round(avg(Exchange),2) as avg_exchange 
	from exchange_rates
	group  by 
	currency,
    year,
    month),
ranked_month as (
	  SELECT
        `Currency`,
        year,
        month,
        avg_exchange,
        row_number() over(partition by Currency order by avg_exchange , year ,month) as rn 
        from monthly_rates)
select 
	currency,
    year,
    month,
    round(avg_exchange,2) as highest_monthly_avg_exchange
from ranked_month
where rn = 1 
order by Currency;

#Q23. Compare each month's average rate with the previous month.
with monthly_rates as (
	select
	Currency,
	YEAR(Date) AS year,
	month(Date) as month,
	round(avg(Exchange),2) as avg_exchange 
	from exchange_rates
	group  by 
	currency,
    year,
    month),
rate_comparison as(
	select 
    currency,
    year,
    month,
    avg_exchange,
    lag(avg_exchange) over(partition by currency order by year,month) as previous_month_rate
    from monthly_rates)
select
Currency,
year,
month,
round(avg_exchange,2) as monthly_avg,
round(previous_month_rate,2) as previous_month_rate,
round(avg_exchange-previous_month_rate,2) as rate_diff
from rate_comparison
order by currency,year,month;

#Q25. Summarize record count, date range, minimum, maximum, and average rate by currency.
select 
currency,
count(*) as total_record,
min(date) as earliest_date,
max(date) as latest_date,
round(min(Exchange),2) as min_rate,
round(max(Exchange),2) as max_rate,
round(avg(exchange),2) as avg_rate
from exchange_rates
group by currency
order by currency;
    
        