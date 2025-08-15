with src as (
    select * from {{ source('saas_raw', 'payments') }}
)
select
    cast(payment_id as varchar)      as payment_id,
    cast(invoice_id as varchar)      as invoice_id,
    try_to_timestamp_ntz(paid_at)    as paid_at,
    try_to_number(amount)            as amount,
    lower(method)                    as method
from src