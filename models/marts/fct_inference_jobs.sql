{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='job_id'
    )
}}

select
    job_id,
    customer_id,
    ai_model_id,
    created_at,
    job_date,
    channel,
    sdk_version,
    job_status,
    input_tokens,
    output_tokens,
    input_tokens + output_tokens as total_tokens,
    latency_ms,
    usage_revenue_usd,
    compute_cost_usd,
    loaded_at
from {{ ref('int_inference_jobs_priced') }}

{% if is_incremental() %}
-- On normal runs, read only the rows loaded since the last run
where loaded_at > (select max(loaded_at) from {{ this }})
{% endif %}