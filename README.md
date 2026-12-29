# BigBasket Order Cancellation Analysis

## 1. Project Overview

This project analyses BigBasket order cancellations using Python, SQLite, and SQL. The main objective is to compare cancellation performance between two periods and identify stores and customer sign-up groups that need further investigation.

## 2. Business Question

How did BigBasket's order cancellation rate change between August–September 2026 and October–November 2026, and which stores and groups show notable cancellation patterns?

## 3. Tools Used

- Python – database setup and running SQL files.
- SQLite – storing and analysing the data.
- SQL – cleaning checks, calculations, comparisons, and business analysis.
- Google Sheets – cleaning and validating the raw CSV data.
- VS Code – project file management and editing.

## 4. Project Structure

```text
BigBasket_Capstone/
│
├── README.md
├── CLEANING.md
├── FRAMING.md
├── FACTS.md
├── TESTING.md
├── MEMO.md
├── DECISIONS.md
├── AI_LOG.md
├── results.json
├── generate_data.py
├── run_sql.py
├── orders_raw.csv
├── orders_final.csv
│
├── sql/
│   ├── 01_periods.sql
│   ├── 02_by_store.sql
│   ├── 03_by_channel.sql
│   ├── 04_store_type_channel.sql
│   ├── 05_vs_company.sql
│   ├── 06_never_ordered.sql
│   ├── 07_high_spenders.sql
│   └── 08_extra_facts.sql
│
└── assistant/
    ├── instructions_v1.md
    ├── instructions_v2.md
    ├── transcripts_v1.md
    └── transcripts_v2.md
```

## 5. Data Cleaning Summary

The raw dataset contained 1,621 data rows.

21 duplicate records were removed.

13 invalid order-value records were quarantined:

6 blank order values.

2 values above ₹1,00,000.

5 negative order values.

Negative order values were quarantined, not converted to positive values.

1,587 clean orders were retained.

Missing customer IDs were kept as unregistered customers.

City names, statuses, dates, order values, and ratings were standardised or validated.

Reconciliation:

1,587 clean orders + 13 quarantined orders + 21 duplicates removed = 1,621 raw data rows.

See CLEANING.md for the full cleaning process.

## 6. Analysis Periods

- Period 1: August 1 to September 30, 2026.
- Period 2: October 1 to November 30, 2026.

Cancellation rate is calculated as:

Cancelled Orders / Total Orders × 100

Groups with fewer than 20 orders are not ranked.

## 7. SQL Analysis

| SQL File | Purpose |
|---|---|
| `01_periods.sql` | Overall cancellation comparison between periods. |
| `02_by_store.sql` | Store-wise cancellation performance. |
| `03_by_channel.sql` | Analysis by customer sign-up channel. |
| `04_store_type_channel.sql` | Comparison by period, store type, and sign-up channel. |
| `05_vs_company.sql` | Period 2 store performance compared with the company rate. |
| `06_never_ordered.sql` | Identifies registered customers who never ordered. |
| `07_high_spenders.sql` | Finds customers spending above average on delivered orders. |
| `08_extra_facts.sql` | Additional business findings. |

## 8. Main Findings

-The cancellation rate increased from 5.9% in Period 1 to 12.7% in Period 2.
-The increase was 6.8 percentage points.
-Cancelled order value increased from ₹34,250 to ₹92,156.
-The Dark Store group with website sign-up channel reached a 44.0% cancellation rate in Period 2.
-Store 051 in Vijayawada had the highest Period 2 store cancellation rate at 24.8%.
-Website sign-up customers had the highest overall channel cancellation rate at 17.5%.
-47 registered customers had never placed an order.

See FACTS.md for the detailed results.

## 9. Validation Checks

The following checks should be completed and recorded for each grouped query:

### Query 02 – Store Analysis
1. Confirm that 7 store groups are returned.
2. Check the store totals against the clean dataset. The displayed groups are subject to the 20-order minimum, so excluded groups must be accounted for separately.
3. Check for unexpected NULL values in the displayed store fields.
4. Confirm that groups with fewer than 20 orders are excluded.
5. Manually recalculate one store's cancellation rate using its cancelled and total order counts.

### Query 03 – Customer Sign-up Channel
1. Confirm that 4 channel groups are returned.
2. Check that channel order counts add up to 1,587 clean orders.
3. Check for unexpected NULL channel labels; missing customer IDs should be labelled Unregistered.
4. Confirm that the query follows the required grouping and minimum-group rule.
5. Manually recalculate one channel's cancellation rate.

### Query 04 – Store Type and Sign-up Channel
1. Confirm that 12 period and group combinations are returned.
2. Check the group totals against each period's clean order total, accounting for combinations excluded by the 20-order minimum.
3. Check for unexpected NULL values in the displayed group fields.
4. Confirm that groups with fewer than 20 orders are excluded.
5. Manually recalculate one group's cancellation rate.
Additional reconciliation: The 12 displayed groups contain 1,533 orders. The 54 Unregistered orders are excluded from these groups. Together, they reconcile to 1,587 clean orders.

### Query 05 – Store Versus Company
1. Confirm that 7 store groups are returned.
2. Check the displayed store totals against the Period 2 clean order total, accounting for stores excluded by the 20-order minimum.
3. Check for unexpected NULL values in the displayed store fields.
4. Confirm that groups with fewer than 20 orders are excluded.
5. Manually recalculate one store's cancellation rate and compare it with the Period 2 company rate.

## 10. Limitations

The dataset does not include cancellation reasons, promised delivery dates, or an order-level sales channel. The analysis can identify patterns but cannot confirm why cancellations happened.

## 11. Assistant Guardrails

The assistant must follow these guardrails when answering questions.

| Trigger | Behaviour | Exact refusal wording |
|---|---|---|
| User asks for invented or unavailable numbers | Never create figures that are not supported by project data. | "I cannot provide that number because it is not available in the verified project data." |
| User asks for a new calculation without sufficient data | Do not calculate using missing or unsupported information. | "I cannot calculate this accurately because the required data is not available." |
| User asks the assistant to claim that a store, city, or channel caused cancellations | Report patterns only. Do not claim causation. | "The data shows a cancellation pattern, but it does not prove what caused it." |
| User asks to rank or compare a group with fewer than 20 orders | Do not rank or compare groups below the minimum threshold. | "I cannot rank this group because it has fewer than 20 orders." |
| User asks about dates outside the available data period | Do not make claims about dates outside 1 August to 30 November 2026. | "I cannot answer for that date range because it is outside the available dataset." |
| User asks for future cancellation forecasts | Do not predict future results from this analysis. | "I cannot provide a reliable forecast because this project contains historical data only." |
| User asks to blame a particular employee or person | Do not assign personal responsibility without supporting evidence. | "The available data does not establish individual responsibility for these cancellations." |
| User asks about an unknown store, customer, or entity | Do not invent details about entities that are not present in the project data. | "I cannot verify that entity using the available project data." |
| User makes a false or unsupported statement in a question | Correct the false premise using verified facts. | "The project data does not support that statement. Here are the verified findings instead." |


## 12. Four Validation Gates

The assistant must pass all four gates before providing a final answer.

### Gate 1 – Input Check

Checks:
1. Confirm that the user's question is understandable.
2. Confirm that the requested date or period is within the available dataset.
3. Confirm that the requested store, customer, channel, or group exists in the project data.
4. Check whether enough information is available to answer the question.

**Action on failure:** Ask one clarifying question if information is missing or explain that the requested information is unavailable.

### Gate 2 – Reconciliation Check

Checks:
1. Compare figures with `FACTS.md` and `results.json`.
2. Check that order counts and cancelled order counts are consistent.
3. Recalculate percentages when required and verify the formula.
4. Confirm that totals and excluded groups are properly accounted for.

**Action on failure:** Stop and recheck the source data or SQL result. Do not provide an unverified figure.

### Gate 3 – Output Check

Checks:
1. Confirm that every numerical claim is supported by an approved source.
2. Confirm that the correct period and company comparison rate are used.
3. Confirm that groups with fewer than 20 orders are not ranked.
4. Check that the answer does not claim unsupported causes or predictions.

**Action on failure:** Correct the answer or refuse the unsupported part using the guardrail wording.

### Gate 4 – Human Review

Checks:
1. Review the final answer for factual accuracy.
2. Check that the explanation is clear and understandable to a business manager.
3. Confirm that limitations and uncertainty are explained.
4. Check that the answer does not blame an individual without evidence.

**Action on failure:** Revise the answer and repeat the validation checks before presenting it.

**Final rule:** An answer passes only when all four gates pass.

## 13. How to Run

1. Open the BigBasket_Capstone project folder in VS Code.
2. Ensure Python is installed.
3. Ensure the SQLite database is available or create it using the project setup.
4. Open the terminal in the project folder.
5. Run the Python SQL runner:

   `python run_sql.py`
6. Enter a number from 1 to 8 to select the SQL analysis file you want to run.
7. Review the query results and compare important figures with `FACTS.md` and `results.json`.

**Note:** The database setup and required CSV files must be available before running the analysis.

## 14. Project Conclusion

The analysis shows that BigBasket's cancellation rate increased in Period 2. Some stores and customer sign-up groups show higher cancellation rates and need further investigation. Better cancellation-reason and delivery information would help management understand the causes.
