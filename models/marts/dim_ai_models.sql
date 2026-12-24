select
    ai_model_id,
    model_name,
    model_family,
    input_price_per_m,
    output_price_per_m,
    input_cost_per_m,
    output_cost_per_m
from {{ ref('stg_product__ai_models') }}