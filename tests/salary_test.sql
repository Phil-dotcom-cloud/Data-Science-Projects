select *
from {{ ref('dim_employee') }}
where (salary >= 35000 and salary_band != 'high')
   or (salary < 35000 and salary_band != 'standard')
   or salary < 0