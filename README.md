# SQL Server — Slowly Changing Dimensions

## Project Overview

This project demonstrates dimensional data modelling and incremental ETL processing using Microsoft SQL Server. It implements Slowly Changing Dimension (SCD) Types 0, 1 and 2 to manage employee information, preserve historical changes and maintain accurate timesheet records.

## Business Objective

Maintain accurate employee information and historical reporting while ensuring timesheet records are associated with the appropriate employee dimension version.

## Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- Dimensional Modelling
- ETL Processing
- Git and GitHub

## Technical Implementation

- SCD Type 0 — Retains original attribute values.
- SCD Type 1 — Updates existing attributes without preserving their previous values.
- SCD Type 2 — Creates historical dimension versions using surrogate keys, effective dates and current-record indicators.
- Staging tables for incoming data.
- Historical dimension key mapping.
- Transaction handling and duplicate prevention.
- Data quality validation.

## Database Architecture

The solution consists of an employee dimension, a timesheet fact table and a staging table for processing incoming records.

## Validation Results

| Validation | Result |
|---|---:|
| Employee dimension records | 16 |
| Timesheet fact records | 70 |
| Invalid current employee versions | 0 |
| Overlapping historical records | 0 |
| Duplicate fact records | 0 |
| Invalid historical fact mappings | 0 |

All six data validation checks passed for the supplied sample dataset.

## Execution Order

Execute the SQL scripts in numerical order using SQL Server Management Studio:

1. `01_database_setup.sql`
2. `02_initial_dimension_load.sql`
3. `03_initial_fact_load.sql`
4. `04_staging_load.sql`
5. `05_scd_processing.sql`
6. `06_validation.sql`

Use a dedicated database and ensure all scripts reference the same database name.

## Limitations

This project demonstrates batch-based ETL processing using a sample dataset. Production-scale performance, concurrent processing and arbitrary historical changes have not been tested.

## Academic Background

Originally developed for DATA 445 at the Southern Alberta Institute of Technology (SAIT) and subsequently adapted for professional portfolio presentation.

## Author

Anas Zafar