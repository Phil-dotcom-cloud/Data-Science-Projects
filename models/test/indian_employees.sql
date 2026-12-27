{{config(materialized = 'table')}}

select name,
    salary,
    country
    from {{ref("dim_employee")}}
    where country = 'india'