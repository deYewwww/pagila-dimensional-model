# Pagila Dimensional Model

Star schema design for video rental analytics, built on the Pagila (PostgreSQL sample) database.

## Schema Design 

- **Grain:** One row per rental transaction
- **Fact table:** `fact_rental` (rental_amount, rental_duration)

- **Dimensions:** `dim_customer`, `dim_film`, `dim_store`, `dim_staff`, `dim_date`

## Project Structure
- `schema/` — DDL for creating dimension and fact tables
- `etl/` — SQL to populate each table from Pagila source
- `validation/` — Data quality checks post-load

## Tech Stack
PostgreSQL 16, dimensional modeling (Kimball methodology)
