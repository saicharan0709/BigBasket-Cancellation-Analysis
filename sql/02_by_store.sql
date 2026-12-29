
-- 02. Store-wise cancellation analysis

WITH company_summary AS (
    SELECT
        100.0 * SUM(
            CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END
        ) / COUNT(*) AS company_rate
    FROM orders_clean
),

store_summary AS (
    SELECT
        store_code,
        city,
        COUNT(*) AS total_orders,
        SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
            AS cancelled_orders,
        ROUND(
            100.0 * SUM(
                CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END
            ) / COUNT(*), 1
        ) AS cancellation_rate,
        ROUND(
            SUM(
                CASE WHEN status = 'cancelled' THEN order_value ELSE 0 END
            ), 2
        ) AS cancelled_order_value
    FROM orders_clean
    GROUP BY store_code, city
    HAVING COUNT(*) >= 20
)

SELECT
    s.store_code,
    s.city,
    s.total_orders,
    s.cancelled_orders,
    s.cancellation_rate,
    s.cancelled_order_value,
    ROUND(c.company_rate, 1) AS company_rate,
    CASE
        WHEN s.cancellation_rate > c.company_rate
            THEN 'Above company rate'
        ELSE 'At or below company rate'
    END AS comparison
FROM store_summary s
CROSS JOIN company_summary c
ORDER BY s.cancellation_rate DESC;
