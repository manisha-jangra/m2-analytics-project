SELECT
    ROUND(
        SUM(amount) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM fact_orders;