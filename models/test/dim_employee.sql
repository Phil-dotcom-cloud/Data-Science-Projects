select id, lower(name) as name, salary, case when upper(country) in ('IND', 'INDIA') then 'india' else lower(country) end as country
from DATABSE_TEST2.TEST.EMP_TEST1