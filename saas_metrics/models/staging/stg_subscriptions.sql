with src as (
    select * from {{ source('saas_raw', 'subscriptions') }}
)
select
    cast(subscription_id as varchar) as subscription_id,
    cast(customer_id as varchar)     as customer_id,
    lower(status)                    as status,
    try_to_timestamp_ntz(start_date) as start_date,
    try_to_timestamp_ntz(nullif(cancel_date, '')) as cancel_date,
    try_to_number(monthly_price)     as monthly_price,
    coalesce(lower(plan_name), 'standard') as plan_name
from src