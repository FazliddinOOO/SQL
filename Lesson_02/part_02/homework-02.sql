-- 1-topshiriq
select product_name
from products
where product_name like 'Ch%';

-- 2-topshiriq
select product_name
from products
where product_name like '%s';

-- 3-topshiriq
select product_name
from products
where product_name like '%on%';

-- 4-topshiriq
select product_name
from products
where product_name like 'Ch___';

-- 5-topshiriq
select contact_name , country
from customers
where country in ('Germany', 'France', 'Brazil')


-- 6-topshiriq
select product_name, unit_price
from products
where unit_price between 10 and 30;

-- 7-topshiriq
select sum(units_in_stock) as "TotalUnitsIntStock"
from products;

-- 8- topshiriq
select avg(unit_price) as "AveragePrice"
from products;

-- 9-topshiriq
select count(*) from products

--10-topshiriq
select min(unit_price) as "min_price",
	   max(unit_price) as "max_price"
from products;


--11-topshiriq
select company_name , country
from customers
where country not in ('France', 'Germany');

--12 - topshiriq
select product_name, unit_price
from products
where unit_price not between 10 and 30;

--13 - topshiriq
select product_name
from products
where product_name not like ('Ch%');

--14 - topshiriq
select product_name
from products
where product_name  ilike ('%chai%');


-- 15-topshiriq
select order_id, customer_id, order_date
from orders
where order_date >= '1997-01-01'
and order_date < '1998-01-01'


-- 16-topshiriq
select product_name,category_id ,unit_price
from Products
where unit_price > any (
	  select unit_price
	  from products
	  where category_id = 1 and unit_price is not null
	  
)

select product_name , unit_price, category_id
from products
where category_id =1
order by unit_price asc;


-- 17-topshiriq
select product_name, unit_price
from products
where unit_price > all(
	select unit_price 
	from products
	where category_id=1  and unit_price is not null
)

-- 18-topshiriq
SELECT c.customer_id, c.company_name
FROM public.customers AS c
WHERE EXISTS (
    SELECT 1
    FROM public.orders AS o
    WHERE o.customer_id = c.customer_id
);

-- 19-topshiriq
SELECT c.customer_id, c.company_name
FROM public.customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM public.orders AS o
    WHERE o.customer_id = c.customer_id
);


-- 20-topshiriq
select product_name, product_id
from products
where unit_price is not null
offset 5 limit 10;
