with jobs as (
    select * from {{ ref('stg_product__inference_jobs') }}
),

ai_models as (
    select * from {{ ref('stg_product__ai_models') }}
),

amounts as (
    select
        jobs.*,
        {{ token_amount('jobs.input_tokens', 'ai_models.input_price_per_m') }}
            + {{ token_amount('jobs.output_tokens', 'ai_models.output_price_per_m') }}
            as list_amount_usd,
        {{ token_amount('jobs.input_tokens', 'ai_models.input_cost_per_m') }}
            + {{ token_amount('jobs.output_tokens', 'ai_models.output_cost_per_m') }}
            as compute_cost_usd
    from jobs
    inner join ai_models
        on jobs.ai_model_id = ai_models.ai_model_id
)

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
    latency_ms,
    -- Business rule: customers pay only for successful jobs,
    -- but QuillMind pays for the compute of every job
    case when job_status = 'success' then list_amount_usd else 0 end as usage_revenue_usd,
    compute_cost_usd,
    loaded_at
from amounts