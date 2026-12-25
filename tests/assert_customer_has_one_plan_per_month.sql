-- Returns customers that pay two plans in the same month (must be none)
select
    customer_id,
    month_end_date,
    count(*) as active_plans
from {{ ref('fct_mrr_monthly') }}
group by customer_id, month_end_date
having count(*) > 1