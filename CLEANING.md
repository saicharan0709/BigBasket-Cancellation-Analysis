# Data Cleaning and Validation

## 1. Raw Data
- Original raw records: 1,621 (excluding header).
- Original file: `orders_raw.csv`.
- The original raw data was preserved without modification.

## 2. Duplicate Removal
- Duplicate records were identified using `order_id`.
- Duplicate records removed: 21.
- Records remaining after duplicate removal: 1,600.

## 3. Order Value Validation
- Blank order values, values above ₹1,00,000, and negative order values were treated as invalid.
- Invalid order-value records were moved to a separate quarantine file with reasons.
- Records quarantined: 13:
  - 6 blank order values.
  - 2 order values above ₹1,00,000.
  - 5 negative order values.
- Negative order values were not converted to positive values.
- Records remaining after quarantine: 1,587.

## 4. Customer ID Handling
- Missing `customer_id` values were treated as unregistered buyers.
- These records were retained in the cleaned dataset.
- Missing customer IDs were not treated as invalid orders.

## 5. Date Cleaning
- Order dates and delivery dates were standardized.
- Dates were converted to a consistent date format.
- Blank delivery dates for cancelled orders were retained where applicable.
- No invalid dates remained in the cleaned dataset.

## 6. Rating Cleaning
- Ratings from 1 to 5 were retained.
- Ratings outside the 1–5 range, including 0 and 6, were converted to blank.
- The original rating column was preserved.
- A separate `rating_clean` column was created.

## 7. City and Status Standardization
- City names were trimmed and standardized.
- Known city spelling variations were mapped to standard names.
- Order statuses were trimmed and standardized.
- The spelling `canceled` was standardized to `cancelled`.

## 8. Final Reconciliation

- Original raw records: 1,621
- Duplicate records removed: 21
- Invalid order-value records quarantined: 13
- Final clean records: 1,587

**Reconciliation:** 1,587 + 13 + 21 = 1,621.

## 9. Final Dataset
- Final cleaned dataset: `orders_final.csv`.
- Clean records: 1,587 (excluding header).
- Quarantined records: 13 (excluding header).
- Quarantine file: `orders_quarantine.csv`.
- Original raw data was preserved.
- Quarantined records were retained separately with reasons.

## 10. Validation Summary

The cleaned dataset was checked for:
- Duplicate order IDs: 0.
- Negative order values: 0.
- Blank order values: 0.
- Order values above ₹1,00,000: 0.
- Invalid dates.
- Ratings outside the 1–5 range.
- Inconsistent city names.
- Inconsistent order statuses.
- Missing customer IDs, which were retained as unregistered buyers.

The final `orders_clean` database table contains 1,587 records and passed the duplicate order ID, negative value, blank value, and high-value validation checks.