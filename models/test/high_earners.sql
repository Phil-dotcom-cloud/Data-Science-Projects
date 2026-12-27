
{{ config(materialized='table', alias='employees_high_salary') }}

select
    name,
    salary,
    country
from {{ ref('dim_employee') }}
where salary >= 35000