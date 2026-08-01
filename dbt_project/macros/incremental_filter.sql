{% macro incremental_filter(date_column) %}

{% if is_incremental()
      and not var('start_date', none)
      and not var('end_date', none) %}

where {{ date_column }} > (
    select coalesce(max({{ date_column }}), '1900-01-01')
    from {{ this }}
)

{% endif %}

{% endmacro %}
