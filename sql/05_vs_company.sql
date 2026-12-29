
-- 05. Compare Period 2 store cancellation rates with company rate

WITH parsed_orders AS (
    SELECT
        o.*,
        date(
            '20' || substr(o.order_date,
                instr(o.order_date, '/') +
                instr(substr(o.order_date, instr(o.order_date, '/') + 1), '/') + 1, 2)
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

period2_orders AS (
    SELECT *
    FROM parsed_orders
    WHERE clean_date BETWEEN '2026-10-01' AND '2026-11-30'
),

company_summary AS (
    SELECT
        100.0 * SUM(
            CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END
        ) / COUNT(*) AS company_rate
    FROM period2_orders
),

store_summary AS (
    SELECT
        store_code,
        city,
        COUNT(*) AS total_orders,
        SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
            AS cancelled_orders,
        ROUND(
            100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
            / COUNT(*), 1
        ) AS cancellation_rate
    FROM period2_orders
    GROUP BY store_code, city
    HAVING COUNT(*) >= 20
)

SELECT
    s.store_code,
    s.city,
    s.total_orders,
    s.cancelled_orders,
    s.cancellation_rate,
    ROUND(c.company_rate, 1) AS company_rate,
    CASE
        WHEN s.cancellation_rate > c.company_rate
            THEN 'Above company rate'
        ELSE 'At or below company rate'
    END AS comparison
FROM store_summary s
CROSS JOIN company_summary c
ORDER BY s.cancellation_rate DESC;
