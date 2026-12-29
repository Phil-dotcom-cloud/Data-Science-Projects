{{ config(post_hook="select count(*) from {{ this }}") }}

select *
from {{ ref('dim_employee') }}
{% if target.schema != 'dbt_prod' %}
limit 3
{% endif %}
