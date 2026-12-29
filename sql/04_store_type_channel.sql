
-- 04. Cancellation analysis by store type, sign-up channel and period

WITH parsed_orders AS (
    SELECT
        o.*,
        date(
            '20' || substr(o.order_date, instr(o.order_date, '/') + instr(substr(o.order_date, instr(o.order_date, '/') + 1), '/') + 1, 2)
            || '-' ||
            printf('%02d', CAST(
                substr(
                    o.order_date,
                    instr(o.order_date, '/') + 1,
                    instr(substr(o.order_date, instr(o.order_date, '/') + 1), '/') - 1
                ) AS INTEGER
            ))
            || '-' ||
            printf('%02d', CAST(
                substr(o.order_date, 1, instr(o.order_date, '/') - 1)
                AS INTEGER
            ))
        ) AS clean_date
    FROM orders_clean o
),

order_details AS (
    SELECT
        CASE
            WHEN clean_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 'Period 1'
            WHEN clean_date BETWEEN '2026-10-01' AND '2026-11-30'
                THEN 'Period 2'
        END AS period,
        COALESCE(s.store_type, 'Unknown') AS store_type,
        CASE
            WHEN c.sign_up_channel IS NULL OR TRIM(c.sign_up_channel) = ''
                THEN 'Unregistered'
            ELSE c.sign_up_channel
        END AS sign_up_channel,
        p.status,
        p.order_value
    FROM parsed_orders p
    LEFT JOIN stores s ON p.store_code = s.store_code
    LEFT JOIN customers c ON p.customer_id = c.customer_id
    WHERE clean_date BETWEEN '2026-08-01' AND '2026-11-30'
)

SELECT
    period,
    store_type,
    sign_up_channel,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(
        100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        / COUNT(*), 1
    ) AS cancellation_rate,
    ROUND(
        SUM(CASE WHEN status = 'cancelled' THEN order_value ELSE 0 END), 2
    ) AS cancelled_order_value
FROM order_details
GROUP BY period, store_type, sign_up_channel
HAVING COUNT(*) >= 20
ORDER BY period, store_type, cancellation_rate DESC;
