select
    feedback.feedback_id,
    feedback.job_id,
    jobs.customer_id,
    jobs.ai_model_id,
    feedback.feedback_date,
    feedback.rating
from {{ ref('stg_product__job_feedback') }} as feedback
inner join {{ ref('stg_product__inference_jobs') }} as jobs
    on feedback.job_id = jobs.job_id