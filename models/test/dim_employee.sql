select id, lower(name) as name, salary, case when 'IND' then 'india' else lower(country) end as country
from emp_test1