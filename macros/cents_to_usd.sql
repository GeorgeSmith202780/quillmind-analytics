{% macro cents_to_usd(column_name) -%}
    cast({{ column_name }} / 100 as number(12, 2))
{%- endmacro %}