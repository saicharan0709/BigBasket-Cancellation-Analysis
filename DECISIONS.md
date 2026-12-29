# Project Decisions

| No. | Decision | Reason |
|---|---|---|
| 1 | Kept one record for each duplicate order ID. | Duplicate order IDs should not be counted more than once. |
| 2 | Moved orders with blank, above ₹100,000, or negative order values to quarantine. | Missing, unusually high, and negative order values required separate review instead of being included in the cleaned dataset. |
| 3 | Kept missing customer IDs as unregistered customers. | Missing customer information does not make the order invalid. |
| 4 | Standardised city names and order statuses. | Consistent values make grouping and comparison more accurate. |
| 5 | Converted order values into numeric values. | Numeric values are required for totals and averages. |
| 6 | Treated slash-formatted dates as day/month/year. | This matches the date format used in the source data. |
| 7 | Replaced ratings outside the 1–5 range with blank values. | Invalid ratings should not affect rating calculations. |
| 8 | Used August–September 2026 as Period 1 and October–November 2026 as Period 2. | These are the two comparison periods defined for the project. |
| 9 | Applied a minimum group size of 20 orders when ranking groups. | Very small groups may produce misleading cancellation rates. |
| 10 | Used `NOT EXISTS` to identify customers who never ordered. | `NOT IN` can return an incorrect result when the orders table contains NULL customer IDs. |
| 11 | Used customer sign-up channel instead of treating it as order sales channel. | The dataset does not contain an order-level sales channel column. |
| 12 | Avoided making claims about the reasons for cancellations. | The dataset does not include cancellation reasons or promised delivery dates. |

## Final Decision

The analysis focuses on identifying cancellation patterns and areas that need further investigation. It does not assume that a particular store, city, or channel caused the increase in cancellations.