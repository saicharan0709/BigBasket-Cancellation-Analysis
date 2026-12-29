
-- 08. Extra business facts

-- Prepare dates and join the required tables
DROP VIEW IF EXISTS extra_order_details;

CREATE TEMP VIEW extra_order_details AS
SELECT
    o.*,
    s.store_name,
    s.store_type,
    s.date_opened,
    CASE
        WHEN c.sign_up_channel IS NULL OR TRIM(c.sign_up_channel) = ''
            THEN 'Unregistered'
        ELSE c.sign_up_channel
    END AS sign_up_channel,
    date(
        '20' || substr(
            o.order_date,
            instr(o.order_date, '/') +
            instr(substr(o.order_date, instr(o.order_date, '/') + 1), '/') + 1,
            2
        ) || '-' ||
        printf('%02d', CAST(
            substr(
                o.order_date,
                instr(o.order_date, '/') + 1,
                instr(substr(o.order_date, instr(o.order_date, '/') + 1), '/') - 1
            ) AS INTEGER
        )) || '-' ||
        printf('%02d', CAST(
            substr(o.order_date, 1, instr(o.order_date, '/') - 1)
            AS INTEGER
        ))
    ) AS clean_date
FROM orders_clean o
LEFT JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id;


-- FACT 1: Average website orders per reliable Dark Store, each period
WITH store_counts AS (
    SELECT
        CASE
            WHEN clean_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 'Period 1'
            ELSE 'Period 2'
        END AS period,
        store_code,
        COUNT(*) AS total_orders,
        SUM(CASE WHEN sign_up_channel = 'website' THEN 1 ELSE 0 END)
            AS website_orders
    FROM extra_order_details
    WHERE clean_date BETWEEN '2026-08-01' AND '2026-11-30'
      AND store_type = 'Dark Store'
    GROUP BY period, store_code
    HAVING COUNT(*) >= 20
)
SELECT
    period,
    COUNT(*) AS reliable_dark_stores,
    ROUND(AVG(website_orders), 2) AS average_website_orders_per_store
FROM store_counts
GROUP BY period
ORDER BY period;


-- FACT 2: Vijayawada Central website orders compared with other channels
SELECT
    store_name,
    CASE
        WHEN clean_date BETWEEN '2026-08-01' AND '2026-09-30'
            THEN 'Period 1'
        ELSE 'Period 2'
    END AS period,
    SUM(CASE WHEN sign_up_channel = 'website' THEN 1 ELSE 0 END)
        AS website_orders,
    SUM(CASE WHEN sign_up_channel <> 'website' THEN 1 ELSE 0 END)
        AS other_channel_orders,
    COUNT(*) AS total_orders
FROM extra_order_details
WHERE lower(store_name) LIKE '%vijayawada central%'
  AND clean_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY store_name, period
ORDER BY period;


-- FACT 3: Period 2 orders outside Dark Store website
SELECT
    COUNT(*) AS period2_total_orders,
    SUM(
        CASE
            WHEN store_type = 'Dark Store'
             AND sign_up_channel = 'website' THEN 0
            ELSE 1
        END
    ) AS orders_outside_dark_store_website
FROM extra_order_details
WHERE clean_date BETWEEN '2026-10-01' AND '2026-11-30';


-- FACT 4: Period 2 value lost in Dark Store website orders
SELECT
    COUNT(*) AS cancelled_orders,
    ROUND(SUM(order_value), 2) AS cancelled_value_lost
FROM extra_order_details
WHERE clean_date BETWEEN '2026-10-01' AND '2026-11-30'
  AND store_type = 'Dark Store'
  AND sign_up_channel = 'website'
  AND status = 'cancelled';


-- FACT 5: Opening dates of reliable Period 2 stores below the company rate
WITH company_rate AS (
    SELECT
        100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        / COUNT(*) AS rate
    FROM extra_order_details
    WHERE clean_date BETWEEN '2026-10-01' AND '2026-11-30'
),
store_rates AS (
    SELECT
        store_code,
        store_name,
        city,
        date_opened,
        COUNT(*) AS total_orders,
        100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END)
        / COUNT(*) AS cancellation_rate
    FROM extra_order_details
    WHERE clean_date BETWEEN '2026-10-01' AND '2026-11-30'
    GROUP BY store_code, store_name, city, date_opened
    HAVING COUNT(*) >= 20
)
SELECT
    s.store_code,
    s.store_name,
    s.city,
    s.date_opened,
    s.total_orders,
    ROUND(s.cancellation_rate, 1) AS cancellation_rate,
    ROUND(c.rate, 1) AS company_rate
FROM store_rates s
CROSS JOIN company_rate c
WHERE s.cancellation_rate <= c.rate
ORDER BY s.store_code;


-- FACT 6: Mean ratings per period for rated delivered orders
SELECT
    CASE
        WHEN clean_date BETWEEN '2026-08-01' AND '2026-09-30'
            THEN 'Period 1'
        ELSE 'Period 2'
    END AS period,
    COUNT(rating) AS rated_delivered_orders,
    ROUND(AVG(rating), 2) AS mean_rating
FROM extra_order_details
WHERE status = 'delivered'
  AND rating BETWEEN 1 AND 5
  AND clean_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period
ORDER BY period;


-- FACT 7: Cancelled orders that have a delivery date
SELECT
    COUNT(*) AS cancelled_orders_with_delivery_date
FROM extra_order_details
WHERE status = 'cancelled'
  AND delivery_date IS NOT NULL
  AND TRIM(delivery_date) <> '';


-- FACT 8: Scope of the dataset
SELECT
    'Clean orders from 1 August 2026 to 30 November 2026' AS data_scope,
    COUNT(*) AS total_clean_orders,
    MIN(clean_date) AS first_order_date,
    MAX(clean_date) AS last_order_date
FROM extra_order_details
WHERE clean_date BETWEEN '2026-08-01' AND '2026-11-30';
