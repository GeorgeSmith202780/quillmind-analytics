with customers as (

    select * from {{ ref('stg_crm__customers') }}

),

regions as (

    select * from {{ ref('country_regions') }}

)

select
    customers.customer_id,
    customers.company_name,
    customers.industry,
    customers.segment,
    customers.country_code,
    regions.country_name,
    regions.region,
    customers.signup_date
from customers
left join regions
    on customers.country_code = regions.country_code