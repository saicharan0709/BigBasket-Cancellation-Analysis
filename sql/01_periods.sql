-- 01. Cancellation comparison between two periods

WITH parsed_orders AS (
    SELECT
        order_id,
        status,
        order_value,
        date(
            printf(
                '%04d-%02d-%02d',
                2000 + CAST(substr(order_date, -2) AS INTEGER),
                CAST(
                    substr(
                        substr(order_date, instr(order_date, '/') + 1),
                        1,
                        instr(substr(order_date, instr(order_date, '/') + 1), '/') - 1
                    ) AS INTEGER
                ),
                CAST(substr(order_date, 1, instr(order_date, '/') - 1) AS INTEGER)
            )
        ) AS clean_date
    FROM orders_clean
),

period_data AS (
    SELECT
        CASE
            WHEN clean_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 'Period 1'
            WHEN clean_date BETWEEN '2026-10-01' AND '2026-11-30'
                THEN 'Period 2'
        END AS period,
        status,
        order_value
    FROM parsed_orders
    WHERE clean_date BETWEEN '2026-08-01' AND '2026-11-30'
)

SELECT
    period,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        AS cancelled_orders,
    ROUND(
        100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        / COUNT(*), 1
    ) AS cancellation_rate,
    ROUND(
        SUM(CASE WHEN status = 'cancelled' THEN order_value ELSE 0 END),
        2
    ) AS cancelled_order_value
FROM period_data
GROUP BY period
ORDER BY period;