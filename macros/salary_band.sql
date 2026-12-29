{% macro salary_band(column_name, threshold=35000) %}
    case
        when {{ column_name }} >= {{ threshold }} then 'high'
        else 'standard'
    end
{% endmacro %}
