-- ETL to dim_staff
INSERT INTO pagila_warehouse.dim_staff
    (staff_key, staff_name, email, active)
SELECT
    staff_id,
    first_name || ' ' || last_name,
    email,
    active
FROM public.staff;