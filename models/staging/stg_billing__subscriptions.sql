with source as (

    select * from {{ source('billing', 'subscriptions') }}

)

select
    subscription_id,
    customer_id,
    plan_code,
    {{ cents_to_usd('monthly_amount_cents') }} as monthly_amount_usd,
    start_date,
    end_date
from source