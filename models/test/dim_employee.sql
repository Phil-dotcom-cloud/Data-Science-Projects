select
    id,
    lower(name) as name,
    salary,
    {{ salary_band('salary') }} as salary_band
from {{ source('Raw_Data', 'emp_test1') }}