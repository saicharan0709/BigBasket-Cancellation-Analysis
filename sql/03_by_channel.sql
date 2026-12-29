
-- 03. Cancellation analysis by customer sign-up channel

SELECT
    CASE
        WHEN c.sign_up_channel IS NULL OR TRIM(c.sign_up_channel) = ''
            THEN 'Unregistered'
        ELSE c.sign_up_channel
    END AS sign_up_channel,

    COUNT(*) AS total_orders,

    SUM(
        CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END
    ) AS cancelled_orders,

    ROUND(
        100.0 * SUM(
            CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END
        ) / COUNT(*), 1
    ) AS cancellation_rate,

    ROUND(
        SUM(
            CASE WHEN o.status = 'cancelled' THEN o.order_value ELSE 0 END
        ), 2
    ) AS cancelled_order_value

FROM orders_clean o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id

GROUP BY
    CASE
        WHEN c.sign_up_channel IS NULL OR TRIM(c.sign_up_channel) = ''
            THEN 'Unregistered'
        ELSE c.sign_up_channel
    END

HAVING COUNT(*) >= 20

ORDER BY cancellation_rate DESC;
