# SQL Analysis – Key Facts

## 1. Period Comparison
**Source:** `01_periods.sql`

| Metric | Period 1 | Period 2 |
|---|---:|---:|
| Total orders | 700 | 887 |
| Cancelled orders | 41 | 113 |
| Cancellation rate | 5.9% | 12.7% |
| Cancelled order value | ₹34,250 | ₹92,156 |

**F01:** The cancellation rate increased from 5.9% to 12.7%, a rise of 6.8 percentage points.

**F02:** Cancelled order value increased from ₹34,250 to ₹92,156.

## 2. Store-wise Analysis
**Source:** `02_by_store.sql`

| Store | City | Orders | Cancelled | Rate |
|---|---|---:|---:|---:|
| 051 | Vijayawada | 215 | 35 | 16.3% |
| 041 | Hyderabad | 230 | 32 | 13.9% |
| 061 | Visakhapatnam | 212 | 25 | 11.8% |
| 043 | Hyderabad | 183 | 21 | 11.5% |
| 062 | Visakhapatnam | 339 | 23 | 6.8% |
| 042 | Hyderabad | 230 | 14 | 6.1% |
| 052 | Vijayawada | 172 | 2 | 1.2% |

**F03:** Store 051 in Vijayawada had the highest cancellation rate at 16.3%.

**F04:** Store 052 in Vijayawada had the lowest cancellation rate at 1.2%.

The overall company cancellation rate across both periods was 9.7%. The Period 2 company cancellation rate was 12.7%.

**Note:** Store 071 in Guntur had 6 orders and was excluded because the query uses a minimum group size of 20 orders. The seven displayed stores therefore account for 1,581 orders.

## 3. Customer Sign-up Channel Analysis
**Source:** `03_by_channel.sql`

| Sign-up channel | Orders | Cancelled | Rate |
|---|---:|---:|---:|
| Website | 503 | 88 | 17.5% |
| App | 786 | 49 | 6.2% |
| Referral | 244 | 14 | 5.7% |
| Unregistered | 54 | 3 | 5.6% |

**F05:** Website sign-up customers had the highest cancellation rate at 17.5%.

**F06:** App sign-up customers accounted for the largest number of orders, with 786 orders.

## 4. Store Type and Sign-up Channel
**Source:** `04_store_type_channel.sql`

| Period | Store type | Sign-up channel | Orders | Cancelled | Rate |
|---|---|---|---:|---:|---:|
| P1 | Dark Store | App | 161 | 11 | 6.8% |
| P1 | Dark Store | Website | 143 | 8 | 5.6% |
| P1 | Dark Store | Referral | 51 | 2 | 3.9% |
| P1 | Retail Outlet | Referral | 65 | 5 | 7.7% |
| P1 | Retail Outlet | App | 173 | 11 | 6.4% |
| P1 | Retail Outlet | Website | 85 | 1 | 1.2% |
| P2 | Dark Store | Website | 168 | 74 | 44.0% |
| P2 | Dark Store | App | 229 | 15 | 6.6% |
| P2 | Dark Store | Referral | 66 | 3 | 4.5% |
| P2 | Retail Outlet | Referral | 62 | 4 | 6.5% |
| P2 | Retail Outlet | App | 223 | 12 | 5.4% |
| P2 | Retail Outlet | Website | 107 | 5 | 4.7% |

**F07:** The cancellation rate among Dark Store orders associated with customers who signed up through the website increased from 5.6% in Period 1 to 44.0% in Period 2.

**F08:** The other five displayed store-type and channel groups had Period 2 cancellation rates between 4.5% and 6.6%.

## 5. Store Comparison with Company Rate
**Source:** `05_vs_company.sql`

Period 2 company cancellation rate: **12.7%**

| Store | City | Orders | Cancelled | Rate | Comparison |
|---|---|---:|---:|---:|---|
| 051 | Vijayawada | 125 | 31 | 24.8% | Above |
| 061 | Visakhapatnam | 115 | 21 | 18.3% | Above |
| 043 | Hyderabad | 95 | 17 | 17.9% | Above |
| 041 | Hyderabad | 140 | 21 | 15.0% | Above |
| 042 | Hyderabad | 126 | 10 | 7.9% | At/below |
| 062 | Visakhapatnam | 193 | 10 | 5.2% | At/below |
| 052 | Vijayawada | 87 | 1 | 1.1% | At/below |

**F09:** Four of the seven displayed stores were above the Period 2 company cancellation rate.

**F10:** Store 051 had the highest Period 2 cancellation rate at 24.8%.

## 6. Customers Who Never Ordered
**Source:** `06_never_ordered.sql`

- `NOT IN` result: 0.
- `NOT EXISTS` result: 47.
- Registered customers who never placed an order: **47**.

**F11:** The `NOT EXISTS` query identified 47 registered customers who had never placed an order. The `NOT IN` result was affected by NULL customer IDs in the `orders_clean` table.

## 7. High-Spending Customers
**Source:** `07_high_spenders.sql`

- Average delivered spending per customer in the customer spending calculation: **₹3,149.15**.
- Highest spender in the displayed results: Vikram Raj (Customer ID 1377).
- Total delivered spending by this customer: **₹10,415**.
- Delivered orders by this customer: **9**.

**F12:** Vikram Raj's delivered spending of ₹10,415 was approximately 3.31 times the average delivered spending per customer of ₹3,149.15.

## 8. Additional Facts
**Source:** `08_extra_facts.sql`

- Average website orders per qualifying Dark Store: 35.75 in Period 1 and 40.5 in Period 2.
- Vijayawada Central website sign-up orders: 62 in both periods.
- Vijayawada Central orders from other sign-up channels increased from 28 to 63.
- Period 2 orders outside the Dark Store and website sign-up group: 719 out of 887.
- Cancelled Dark Store website orders in Period 2: 74.
- Cancelled value for these orders: ₹61,707.
- Stores below the Period 2 company rate:
  - Ameerpet Mart: 7.9%.
  - Vijayawada Bypass: 1.1%.
  - Visakhapatnam Gajuwaka: 5.2%.
- Mean rating of delivered orders: 3.72 in Period 1 and 3.77 in Period 2.
- Cancelled orders with a delivery date: 0.
- Total clean orders: 1,587.
- Analysis date range: 1 August 2026 to 30 November 2026.

## 9. Data Limitation

The dataset shows cancellation patterns but does not include cancellation reasons. Therefore, the analysis cannot confirm why cancellations increased in Dark Store website orders.