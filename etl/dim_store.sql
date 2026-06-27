-- ETL to dim_store
INSERT INTO pagila_warehouse.dim_store
    (store_key, address, district, city, country, postal_code)
SELECT
    s.store_id,
    a.address,
    a.district,
    ci.city,
    co.country,
    a.postal_code
FROM public.store as s 
LEFT JOIN public.address as a 
    ON a.address_id = s.address_id
LEFT JOIN public.city as ci 
    ON ci.city_id = a.city_id
LEFT JOIN public.country as co
    ON co.country_id = ci.country_id;