# AI Usage Log

## 1. Project

**Project Name:** BigBasket Order Cancellation Analysis

## 2. AI Tool Used

**AI Tool:** ChatGPT

**Purpose of Use:** Learning, SQL assistance, documentation, and assistant testing.

I used ChatGPT as a learning and assistance tool during the project. It helped me understand technical concepts, review SQL logic, organise documentation, and prepare test conversations for the BigBasket cancellation analysis assistant.

## 3. Purpose of Using AI

The main purposes of using AI were:

- Understanding SQL queries and database concepts.
- Learning data-cleaning and validation techniques.
- Understanding cancellation-rate calculations.
- Organising business questions and analysis findings.
- Preparing project documentation.
- Designing and testing the BigBasket cancellation assistant.
- Improving explanations and identifying possible errors in the analysis.

## 4. AI Assistance During Project Work

| Project Stage | How AI Helped | Output or Result |
|---|---|---|
| Data Cleaning | Explained duplicate records, invalid values, missing customer IDs, and data validation. | Helped document the cleaning process and reconciliation. |
| Business Framing | Helped organise the business problem, questions, and hypotheses. | Supported the preparation of `FRAMING.md`. |
| SQL Analysis | Explained SQL queries, date conversion, joins, grouping, and calculations. | Helped understand the eight SQL analysis files. |
| Validation | Helped review order totals, cancellation rates, and group counts. | Supported checks against the cleaned dataset and SQL results. |
| Documentation | Helped organise and improve project explanations. | Supported `CLEANING.md`, `FACTS.md`, `MEMO.md`, `DECISIONS.md`, `TESTING.md`, and `README.md`. |
| Assistant Design | Helped prepare assistant instructions and test conversations. | Supported Version 1 and Version 2 instructions and transcripts. |

## 5. Representative Prompts and AI Outputs

The following are representative examples of the types of prompts used during the project. They are examples, not an exact transcript of every conversation.

| No. | Representative Prompt | AI Assistance or Output |
|---|---|---|
| 1 | Explain the SQL query step by step. | Explained query logic, joins, grouping, and calculations in simple language. |
| 2 | Help me check whether my cleaned data totals are correct. | Helped review cleaning totals and the reconciliation formula. |
| 3 | Explain how to compare cancellation rates between two periods. | Explained cancellation-rate calculations and percentage-point differences. |
| 4 | Help me identify stores with higher cancellation rates. | Helped understand store comparisons and the company cancellation rate. |
| 5 | Explain the effect of NULL values in NOT IN and NOT EXISTS. | Explained why NULL values affect NOT IN and why NOT EXISTS was used. |
| 6 | Help me prepare project documentation in simple language. | Helped organise the project reports and explanations. |
| 7 | Help me create test questions for the BigBasket cancellation assistant. | Helped prepare normal questions, pushback questions, and questions about missing data. |

## 6. Corrections and Improvements Made

During the project, I reviewed AI suggestions and made corrections where necessary.

- Corrected date conversion logic to handle day/month/year values correctly.
- Checked the effect of NULL customer IDs when using `NOT IN` and `NOT EXISTS`.
- Verified that the minimum 20-order rule was applied to group comparisons.
- Corrected the explanation of customer sign-up channel so it was not treated as an order sales channel.
- Checked grouped order counts against the total number of clean orders.
- Compared important cancellation figures with the SQL results and approved project facts.
- Improved assistant instructions to include validation gates, business rules, and data limitations.
- Reviewed assistant responses to avoid unsupported causal claims.

## 7. Human Review and Validation

AI suggestions were not treated as automatically correct.

I used the following checks during the project:

1. Compared important figures with executed SQL results.
2. Checked order counts and cancellation rates manually.
3. Reviewed the data-cleaning reconciliation.
4. Checked whether the assistant followed the minimum 20-order rule.
5. Reviewed answers for unsupported assumptions and causal claims.
6. Checked whether missing information was explained correctly.

AI assisted with explanations, reviews, and documentation. Data cleaning, SQL execution, result verification, and final project decisions were reviewed by me.

The final findings were based on the cleaned dataset and verified SQL analysis.

## 8. One Thing I Learned

I learned that AI can help explain technical concepts and speed up project work, but its suggestions still need to be checked against actual data.

I understood the importance of validating SQL outputs, checking NULL values, verifying calculations, and identifying limitations before presenting business findings.

I also learned that a high cancellation rate shows a pattern in the data but does not automatically prove the reason behind that pattern.

## 9. Final Note

ChatGPT was used as a learning and assistance tool throughout the project. I reviewed the suggestions, checked important results against the executed SQL queries, and used the cleaned dataset as the basis for the final analysis.

AI assistance supported the project, but the responsibility for reviewing and validating the final project findings remained with me.