-- ETL to dim_date 
select 
    min(rental_date)::date,
    max(rental_date)::date
from public.rental;

INSERT INTO pagila_warehouse.dim_date
    (date_sk, full_date, day_of_week, day_of_month, month, month_name, quarter, year, is_weekend, is_public_holiday)
SELECT
    to_char(d, 'YYYYMMDD')::int,
    d::date,
    extract(dow from d),
    extract(day from d),
    extract(month from d),
    to_char(d, 'month'),
    extract(quarter from d),
    extract(year from d),
    extract(dow from d) in (0, 6),
    FALSE
FROM generate_series('2022-02-14'::date, '2022-08-24'::date, '1 day'::INTERVAL) as d;