-- 1-topshiriq
select * from public.products; 

-- 2-topshiriq
select distinct country  
from public.customers
order by country;

-- 3-topshiriq
select 	product_name as "ProductName",
		unit_price as "Price"
from public.products;

-- 4-topshiriq
select product_name , unit_price 
from public.products
where unit_price > 20;

-- 5-topshiriq
select product_name , unit_price 
from public.products
where units_in_stock <10;

-- 6-topshiriq
select * from public.products
where unit_price is null;

-- 7-topshiriq
select product_name
from public.products
order by product_name asc;

-- 8-topshiriq
select product_name,unit_price
from public.products
order by 
	 unit_price asc,
	 product_name;

-- 9-topshiriq
select company_name, country from customers
where country = 'Germany';

-- 10-topshiriq
select product_name , unit_price
from products
order by unit_price asc
limit 5;


-- 11-topshiriq
select product_name, unit_price, units_in_stock
from products
where unit_price > 20 and units_in_stock >10;

-- 12-topshiriq
select company_name, country
from customers
where country = 'Germany' or country = 'France'

-- 13 - topshiriq
select contact_name, country
from customers
where not (country = 'Germany');

-- 14 - topshiriq
select product_name , unit_price
from products
where unit_price > 10 and unit_price<50

-- 15-topshiriq
select product_name, unit_price, units_in_stock
from products
where unit_price > 25 and units_in_stock >0
order by unit_price asc;


-- 16-topshiriq
select product_name , unit_price, units_in_stock
from products
where (unit_price >=10 and unit_price<=40) and units_in_stock > 50
order by (unit_price), (product_name);

-- 17-topshiriq
select contact_name , country
from customers
where not (country = 'Germany') and country is not null;


-- 18-topshiriq
select product_name as "ProductName",
	    unit_price as "Price",
		units_in_stock 
from products
where unit_price > 20 and units_in_stock >0
order by unit_price asc
limit 10;

-- 19-topshiriq
select company_name, country
from customers
where (country='Germany') or (country='France') or (country='Brazil')
order by country ,company_name
limit 12 ;


-- 20-topshiriq
select product_name, units_in_stock, discontinued
from products
where units_in_stock > 100 or (discontinued = 1)

