with month_ends as (

    select distinct
        last_day(date_day) as month_end_date
    from {{ ref('time_spine_daily') }}
    where date_day <= to_date('{{ var("course_end_date") }}')

),

subscriptions as (

    select * from {{ ref('stg_billing__subscriptions') }}

)

-- One row per customer for each month in which a plan is active on the last day
select
    subscriptions.customer_id
        || '-' || to_char(month_ends.month_end_date, 'YYYY-MM') as customer_month_id,
    subscriptions.customer_id,
    month_ends.month_end_date,
    subscriptions.plan_code,
    subscriptions.monthly_amount_usd as mrr_usd
from month_ends
inner join subscriptions
    on subscriptions.start_date <= month_ends.month_end_date
    and (
        subscriptions.end_date is null
        or subscriptions.end_date > month_ends.month_end_date
    )