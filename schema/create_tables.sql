-- Build Schema in Postgres SQL 
-- Create a dedicated schema to keep it seperate from the raw Pagila tables. 

CREATE schema IF NOT EXISTS pagila_warehouse;

-- Create six tables (1 fact + 5 dim):
CREATE TABLE pagila_warehouse.dim_customer
(
    customer_sk   serial primary key,
    customer_key  int not null,
    customer_name varchar(50),
    email         varchar(100),
    activebool    boolean,
    district      varchar(50),
    city          varchar(50),
    country       varchar(50),
    phone         varchar(50),
    valid_from    date not null,
    valid_to      date default '9999-12-31',
    is_current    boolean not null default TRUE
);

CREATE TABLE pagila_warehouse.dim_film
( 
    film_sk         serial primary key,
    film_key        int not null,
    title           varchar(50),
    category        varchar(50),
    release_year    int,
    rental_duration int,
    rental_rate     numeric(10,2),
    length          int,
    rating          varchar(10)
);

CREATE TABLE pagila_warehouse.dim_store
(
    store_sk    serial primary key,
    store_key   int not null,
    address     varchar(50),
    district    varchar(50),
    city        varchar(50),
    country     varchar(50),
    postal_code int 
)

CREATE TABLE pagila_warehouse.dim_staff
(
    staff_sk   serial primary key,
    staff_key  int not null,
    staff_name varchar(50),
    email      varchar(50),
    active     boolean not null 
)

CREATE TABLE pagila_warehouse.dim_date
(
    date_sk           int primary key,
    full_date         date,
    day_of_week       int,
    day_of_month      int,
    month             int,
    month_name        varchar(50),
    quarter            int,
    year              int,
    is_weekend        boolean not null,
    is_public_holiday boolean not null
)

CREATE TABLE pagila_warehouse.fact_rental
(
    rental_sk     serial primary key,
    rental_key    int,
    customer_sk   int references pagila_warehouse.dim_customer(customer_sk),
    film_sk       int references pagila_warehouse.dim_film(film_sk),
    store_sk      int references pagila_warehouse.dim_store(store_sk),
    staff_sk      int references pagila_warehouse.dim_staff(staff_sk),
    date_sk       int references pagila_warehouse.dim_date(date_sk),
    amount        numeric(10,2),
    duration_days int,
    late_fee      numeric(10,2),
    is_returned   smallint
)