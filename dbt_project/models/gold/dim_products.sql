{{ config(
    materialized='table'
) }}

select distinct

    product_id,

    product_name,

    category,

    brand,

    price

from {{ ref('int_products') }}