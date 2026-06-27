-- ETL to dim_customer
INSERT INTO pagila_warehouse.dim_customer
    (customer_key, customer_name, email, activebool, district, city, country, phone, valid_from)
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name,
    c.email,
    c.activebool,
    a.district,
    ci.city,
    co.country,
    a.phone,
    c.create_date
FROM public.customer as c
LEFT JOIN public.address as a 
    ON a.address_id = c.address_id
LEFT JOIN public.city as ci 
    ON ci.city_id = a.city_id
LEFT JOIN public.country as co 
    ON co.country_id = ci.country_id;