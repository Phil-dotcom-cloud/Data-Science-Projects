
{{ config(post_hook="insert into {{ target.database }}.{{ target.schema }}.dbt_audit select '{{ this.name }}', sysdate()") }}

select
    id,
    lower(name) as name,
    salary,
     case
        when upper(country) in ('IND', 'INDIA') then 'india'
        else lower(country)
    end as country,
    {{ salary_band('salary') }} as salary_band
from {{ source('Raw_Data', 'emp_test1') }}


