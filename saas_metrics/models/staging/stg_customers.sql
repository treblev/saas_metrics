with src as (
    select * from {{ source('saas_raw', 'customers') }}
)
select
    cast(customer_id as varchar)      as customer_id,
    lower(trim(email))                as email,
    coalesce(lower(trim(country)), 'NA') as country,
    try_to_timestamp_ntz(created_at)  as created_at
from src
