{{ config(materialized='incremental', unique_key='id') }}

select *
from {{ source('Raw_Data', 'emp_test1') }}
{% if is_incremental() %}
where loaded_at > (select max(loaded_at) from {{ this }})
{% endif %}