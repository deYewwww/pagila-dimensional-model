-- ETL the fact_rental
INSERT INTO pagila_warehouse.fact_rental
    (rental_key, customer_sk, film_sk, store_sk, staff_sk, date_sk, amount, duration_days, late_fee, is_returned)
SELECT
    r.rental_id,
    dc.customer_sk,
    df.film_sk,
    ds.store_sk,
    dstf.staff_sk,
    dd.date_sk,
    SUM(p.amount),
    EXTRACT(day from (r.return_date - r.rental_date)),
    SUM(p.amount) - f.rental_rate,
    CASE WHEN 
            r.return_date is not null then 1 else 0 
    END 
FROM public.rental as r
LEFT JOIN public.inventory as i 
    ON i.inventory_id = r.inventory_id
LEFT JOIN public.film as f 
    ON f.film_id = i.film_id
LEFT JOIN public.payment as p 
    ON p.rental_id = r.rental_id
LEFT JOIN pagila_warehouse.dim_customer as dc   
    ON dc.customer_key = r.customer_id
    AND dc.is_current = True
LEFT JOIN pagila_warehouse.dim_film as df
    ON df.film_key = f.film_id
LEFT JOIN pagila_warehouse.dim_store as ds
    ON ds.store_key = i.store_id
LEFT JOIN pagila_warehouse.dim_staff as dstf 
    ON dstf.staff_key = r.staff_id
LEFT JOIN pagila_warehouse.dim_date as dd
    ON dd.date_sk = to_char(r.rental_date, 'YYYYMMDD')::INT
GROUP BY r.rental_id, dc.customer_sk, 
    df.film_sk, ds.store_sk, 
    dstf.staff_sk, dd.date_sk,
    r.return_date, r.rental_date,
    f.rental_rate;