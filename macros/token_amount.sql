{# Price or cost of a number of tokens, given a rate per one million tokens #}
{% macro token_amount(tokens, rate_per_million) -%}
    cast({{ tokens }} * {{ rate_per_million }} / 1000000 as number(18, 6))
{%- endmacro %}