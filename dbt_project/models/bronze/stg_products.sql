select
    product_id,
    product_name,
    category,
    brand,
    price

from {{ ref('raw_products') }}