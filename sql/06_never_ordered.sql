
-- 06. Find registered customers who have never placed an order

-- Step 1: Check using NOT IN
-- NULL values in customer_id can affect this result.

SELECT COUNT(*) AS not_in_count
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders_clean
);

-- Step 2: Correct method using NOT EXISTS

SELECT COUNT(*) AS never_ordered_customers
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders_clean o
    WHERE o.customer_id = c.customer_id
);

-- Step 3: Display the customers who never ordered

SELECT
    c.customer_id,
    c.customer_name,
    c.sign_up_date,
    c.sign_up_channel
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders_clean o
    WHERE o.customer_id = c.customer_id
)
ORDER BY c.customer_id;
