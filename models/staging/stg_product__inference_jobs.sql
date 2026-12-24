with source as (

    select * from {{ source('product', 'inference_jobs') }}

),

-- The platform delivers some jobs twice: keep the latest delivery
deduplicated as (

    select *
    from source
    qualify row_number() over (
        partition by job_id
        order by _loaded_at desc
    ) = 1

)

select
    job_id,
    customer_id,
    ai_model_id,
    created_at,
    cast(created_at as date)        as job_date,
    input_tokens,
    output_tokens,
    latency_ms,
    lower(status)                   as job_status,
    metadata:channel::varchar       as channel,
    metadata:sdk_version::varchar   as sdk_version,
    _loaded_at                      as loaded_at
from deduplicated