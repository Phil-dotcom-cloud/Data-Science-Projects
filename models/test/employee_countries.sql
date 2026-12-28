select
    e.name,
    e.country,
    c.country_code
from {{ ref('dim_employee') }} as e
left join {{ ref('country_codes') }} as c
    on e.country = c.country