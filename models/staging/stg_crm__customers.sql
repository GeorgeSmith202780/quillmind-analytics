with source as (

    select * from {{ source('crm', 'customers') }}

),

cleaned as (

    select
        customer_id,
        trim(company_name)               as company_name,
        initcap(trim(industry))          as industry,
        upper(trim(country_code))        as country_code,
        lower(replace(segment, '-', '_')) as segment,
        signup_date,
        updated_at
    from source

)

select * from cleaned