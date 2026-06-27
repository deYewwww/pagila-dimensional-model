
-- Verify dim_date table
select * from pagila_warehouse.dim_date limit 15;
select count(*) from pagila_warehouse.dim_date;


-- Verify dim_customer table
select * from pagila_warehouse.dim_customer limit 10;


-- Verify dim_film table
select * from pagila_warehouse.dim_film limit 10;


-- Verify dim_store table
select * from pagila_warehouse.dim_store limit 10;


-- Verify dim_staff table
select * from pagila_warehouse.dim_staff limit 10;

-- Data Validation Checks for Dimension 
SELECT 'dim_film' AS tbl, COUNT(*) FROM pagila_warehouse.dim_film
UNION ALL
SELECT 'dim_store', COUNT(*) FROM pagila_warehouse.dim_store
UNION ALL
SELECT 'dim_staff', COUNT(*) FROM pagila_warehouse.dim_staff
UNION ALL
SELECT 'src_film', COUNT(*) FROM public.film
UNION ALL
SELECT 'src_store', COUNT(*) FROM public.store
UNION ALL
SELECT 'src_staff', COUNT(*) FROM public.staff;


-- data validation checks for fact_rental
select * from pagila_warehouse.fact_rental limit 15;

-- data integration checks for tact_rental
select 
    'source_rental' as tbl,
    count(*)
from public.rental

UNION ALL 

select 
    'fact_rental',
    count(*)
from pagila_warehouse.fact_rental;

-- Null Checks for fact rental 
select 
    count(*) as total,
    count(customer_sk) as has_customer,
    count(film_sk) as has_film,
    count(amount) as has_amount,
    count(duration_days) as has_duration
from pagila_warehouse.fact_rental;  