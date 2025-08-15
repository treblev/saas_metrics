with src as (
    select * from {{ source('saas_raw', 'invoices') }}
)
select
    cast(invoice_id as varchar)      as invoice_id,
    cast(customer_id as varchar)     as customer_id,
    try_to_timestamp_ntz(invoice_date) as invoice_date,
    try_to_number(amount_due)        as amount_due,
    try_to_number(amount_paid)       as amount_paid,
    lower(status)                    as status,
    coalesce(lower(billing_reason), 'subscription_cycle') as billing_reason
from src