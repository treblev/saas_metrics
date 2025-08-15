with src as (
    select * from {{ source('saas_raw', 'events') }}
)
select
    cast(event_id as varchar)        as event_id,
    cast(customer_id as varchar)     as customer_id,
    lower(event_type)                as event_type,
    try_to_timestamp_ntz(event_ts)   as event_ts
from src