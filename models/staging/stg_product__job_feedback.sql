with source as (

    select * from {{ source('product', 'job_feedback') }}

)

select
    feedback_id,
    job_id,
    rating,
    submitted_at,
    cast(submitted_at as date) as feedback_date
from source