select
    customer_id,
    name as customer_name,
    email,
    city,
    created_at

from {{ ref('raw_customers') }}