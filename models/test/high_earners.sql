
{{ config(materialized='table') }}

select
    name,
    salary,
    country
from {{ ref('dim_employee') }}
where salary >= 35000