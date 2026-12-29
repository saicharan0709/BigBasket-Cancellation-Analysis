
-- 07. Find customers spending above average delivered spend

WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(order_value) AS total_delivered_spend,
        COUNT(*) AS delivered_orders
    FROM orders_clean
    WHERE status = 'delivered'
      AND customer_id IS NOT NULL
    GROUP BY customer_id
),

average_spending AS (
    SELECT
        AVG(total_delivered_spend) AS average_customer_spend
    FROM customer_spending
)

SELECT
    c.customer_id,
    c.customer_name,
    c.sign_up_channel,
    cs.delivered_orders,
    ROUND(cs.total_delivered_spend, 2) AS total_delivered_spend,
    ROUND(a.average_customer_spend, 2) AS average_customer_spend
FROM customer_spending cs
JOIN customers c
    ON cs.customer_id = c.customer_id
CROSS JOIN average_spending a
WHERE cs.total_delivered_spend > a.average_customer_spend
ORDER BY cs.total_delivered_spend DESC;
