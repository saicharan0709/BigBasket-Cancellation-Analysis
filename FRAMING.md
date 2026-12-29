# Business Problem Framing

## 1. Business Context
BigBasket wants to understand order cancellations across its stores and cities. Analysing cancellation patterns can help management identify areas where more attention is needed.

## 2. Business Problem
The objective is to compare cancellation performance between two periods:

- Period 1: August 1 to September 30, 2026
- Period 2: October 1 to November 30, 2026

The main aim is to find out whether the cancellation rate increased or decreased and identify the stores and cities showing notable cancellation patterns.

## 3. Key Questions
- How did the cancellation rate change between the two periods?
- Which stores have cancellation rates above the company rate?
- How do cancellation rates differ across cities?
- What is the total value of cancelled orders?
- Which customers have never placed an order?
- What useful customer and store insights can be identified?

## 4. Hypotheses

| No. | Hypothesis | Required Column | How to Test |
|---|---|---|---|
| 1 | The cancellation rate increased in Period 2 compared to Period 1. | `order_date`, `status` | Compare cancellation rates between both periods. |
| 2 | Some stores have higher cancellation rates than the company average. | `store_code`, `status` | Compare each store's cancellation rate with the company rate. |
| 3 | Cancellation rates differ across cities. | `city`, `status` | Compare cancellation rates across different cities. |
| 4 | The average order value differs between cancelled and delivered orders. | `order_value`, `status` | Additional analysis is required. This comparison is not included in the current eight verified SQL queries. |
| 5 | Some registered customers have never placed an order. | `customer_id` | Compare customer records with customer IDs available in the orders table. |
| 6 | Delivery delays may be a reason for order cancellations. | Promised delivery date and cancellation reason | Cannot be tested because these fields are not available in the dataset. |

## 5. Analysis Approach

The project uses cleaned order data and SQL queries to calculate reliable business facts.

The analysis includes:
- Cancellation comparisons between Period 1 and Period 2.
- Store-level cancellation performance, including city information.
- Customer sign-up channel and store-type comparisons.
- Cancelled order values.
- Customers who have never placed an order.
- Additional customer spending and delivery rating insights.

Any additional analysis not covered by the verified SQL queries should be treated as future analysis rather than a confirmed finding.

## 6. Limitations
The data can show cancellation patterns and differences, but it cannot prove why an order was cancelled. The dataset does not contain cancellation reasons or promised delivery dates. It also does not have an order-level sales channel column.

## 7. Expected Outcome
The final output will help management understand cancellation patterns, identify stores and cities that need attention, and decide what should be investigated further.