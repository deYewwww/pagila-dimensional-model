-- TRUNCATE pagila_warehouse.dim_film RESTART IDENTITY;
-- ETL to dim_film
WITH single_category AS 
(
    SELECT 
        film_id,
        category_id,
        row_number() over(partition by film_id order by category_id) as rnk 
    FROM public.film_category
)
INSERT INTO pagila_warehouse.dim_film
    (film_key, title, category, release_year, rental_duration, rental_rate, length, rating)
SELECT
    f.film_id,
    f.title,
    c.name,
    f.release_year,
    f.rental_duration,
    f.rental_rate,
    f.length,
    f.rating
FROM public.film as f
LEFT JOIN single_category as sc
    ON sc.film_id = f.film_id
LEFT JOIN public.category as c 
    ON c.category_id = sc.category_id
WHERE rnk = 1;