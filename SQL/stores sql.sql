select * from stores;

#Q1. Count all store records.
select 
count(*) as total_stores
from stores;

#Q2. Count distinct StoreKey values.
select
count(distinct StoreKey) as unique_key
from stores;

#Q3. Check for duplicate StoreKey values.
select 
StoreKey,
count(*) as duplicate_key
from stores
group by StoreKey
having count(*) >1;

#Q5. Count stores by country.
select
Country,
count(*) as total_store
from stores
group by Country
order by total_store desc;

#Q6. Count stores by state.
select state,
count(*) as total_store
from stores
group by state
order by total_store;

#Q7. Count stores by country and state.
select 
Country,
state,
count(*) as total_store
from stores
group by Country,state
order by Country,total_store;

#Q8. Find the earliest store opening date.
select 
StoreKey,
Country,
`Open Date`
from stores
where `Open Date` = (select
min(`Open Date`)
from stores);

#Q9. Find the latest store opening date.
select 
StoreKey,
Country,
`Open Date`
from stores
where `Open Date` = (select
max(`Open Date`)
from stores);

#Q10. List the five most recently opened stores.
select
StoreKey,
Country,
`Open Date`
from stores
order by `Open Date` desc
limit 5;

#Q11. List the five earliest opened stores.
select
StoreKey,
Country,
`Open Date`
from stores
order by `Open Date`
limit 5;

#Q12. Count stores opened in each year.
select
year(`Open Date`) as year,
count(*) as total_stores
from stores
group by year
order by year;

#Q13. Count stores opened in each decade, where dates allow.
select 
floor(year(`Open Date`)/10)*10 as open_decade,
count(*) as total_stores
from stores
group by open_decade
order by total_stores;

#Q14. Calculate how long each store has been open as of a chosen analysis date.
select
StoreKey,
Country,
State,
`Open Date`,
timestampdiff(Year,`Open Date`,curdate()) as year_open
from stores
where `Open Date` is not null
order by year_open desc;

#Q15. Group stores by years since opening.
select
	case
		when timestampdiff(year,`Open Date`,curdate()) < 5
        then 'Under 5 year'
        when timestampdiff(year,`Open Date`,curdate()) < 10
        then 'Under 5-9 year'
		when timestampdiff(year,`Open Date`,curdate()) < 20
        then 'Under 10-19 year'
        else '20+ years'
        end as store_age_group,
        count(*) as total_stores
from stores
where `Open Date` is not null
group by 
	case
		when timestampdiff(year,`Open Date`,curdate()) < 5
        then 'Under 5 year'
        when timestampdiff(year,`Open Date`,curdate()) < 10
        then 'Under 5-9 year'
		when timestampdiff(year,`Open Date`,curdate()) < 20
        then 'Under 10-19 year'
        else '20+ years'
        end
order by min(timestampdiff(year,`Open Date`,curdate()));



#Q16. Count stores with missing opening dates.
select 
count(*) as missing_open_date
from stores
where `Open Date` is null;

#Q17. Count stores with missing country values.
select
count(*) as missing_country
from stores
where country is null;

#Q18. Count stores with missing state values
select
count(*) as missing_country
from stores
where State is null;

#Q19. Identify the online store record.
select *
from stores
where StoreKey = 0;

#Q20. Compare the online store with physical store records.
select 
	case 
		when StoreKey = 0 Then 'Onlile Store'
        else 'Physical store'
	end as store_type,
	count(*) as total_stores,
	count(`Country`) AS Stores_With_Country,
    count(`State`) AS Stores_With_State,
    count(`Open Date`) AS Stores_With_Open_Date
from stores
group by
	case 
		when StoreKey = 0 Then 'Onlile Store'
        else 'Physical store'
        end;


#Q22. Find states with the most stores.
select 
State,
count(*) as total_stores
from stores
where State is not null
group by State
order by total_stores desc;

#Q23. Find countries with the most stores.
select 
Country,
count(*) as total_stores
from stores
where Country is not null
group by Country
order by total_stores desc;

#Q24. List stores opened after 2015.
select 
`StoreKey`,
`Country`,
`State`,
`Square Meters`,
date(`Open Date`) as open_date
from stores
where date(`Open Date`) > '2015-12-31'
order by open_date desc;

#Q25. Summarize store count and opening-date range by country.
select
Country,
count(*) as total_stores,
min(`Open Date`) as earlieast_open_date,
max(`Open Date`) as latest_open_date
from stores
where Country is not null
group by Country
order by Total_stores desc;


