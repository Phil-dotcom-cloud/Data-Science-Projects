{% set names = ['thabo', 'sarah', 'john'] %}

{% for n in names %}
select '{{ n }}' as name
{% if not loop.last %}union all{% endif %}
{% endfor %}

