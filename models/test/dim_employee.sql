select id, lower(name) as name, salary, case when upper(country) in ('IND', 'INDIA') then 'india' else lower(country) end as country, 
case when salary >= 35000 then 'high' else 'standard'
end as salary_band
from DATABSE_TEST2.TEST.EMP_TEST1
from {{ source('Raw_Data', 'emp_test1') }}