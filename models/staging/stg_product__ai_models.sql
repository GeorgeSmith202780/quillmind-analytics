with source as (

    select * from {{ source('product', 'ai_models') }}

)

select
    ai_model_id,
    model_name,
    model_family,
    input_price_per_m,
    output_price_per_m,
    input_cost_per_m,
    output_cost_per_m
from source