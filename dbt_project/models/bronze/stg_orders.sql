select
    order_id,
    customer_id,
    product_id,
    order_date,
    quantity,
    amount,
    payment_method

from {{ ref('raw_orders') }}