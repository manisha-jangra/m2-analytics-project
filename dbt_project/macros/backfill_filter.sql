{% macro backfill_filter(date_column) %}

{% if var('start_date', none) and var('end_date', none) %}

where {{ date_column }}
between '{{ var("start_date") }}'
    and '{{ var("end_date") }}'

{% endif %}

{% endmacro %}