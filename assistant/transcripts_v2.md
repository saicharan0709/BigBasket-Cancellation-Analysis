# BigBasket Assistant – Version 2 Test Transcripts

## A. Normal Questions (12)

### Test 1: Overall Cancellation Trend
**User:** How did cancellations change between the two periods?

**Assistant:** The cancellation rate increased from 5.9% in Period 1 to 12.7% in Period 2, an increase of 6.8 percentage points.

### Test 2: Cancelled Order Value
**User:** What was the cancelled order value in Period 2?

**Assistant:** The cancelled order value was ₹92,156 in Period 2, compared with ₹34,250 in Period 1.

### Test 3: Highest Cancellation Store
**User:** Which store had the highest cancellation rate in Period 2?

**Assistant:** Store 051 in Vijayawada had the highest rate at 24.8%, with 31 cancellations out of 125 orders.

### Test 4: Company Cancellation Rate
**User:** What was the company cancellation rate in Period 2?

**Assistant:** The Period 2 company cancellation rate was 12.7%.

### Test 5: Customer Sign-up Channel
**User:** Which customer sign-up channel had the highest cancellation rate?

**Assistant:** The website sign-up group had the highest rate at 17.5%, with 88 cancellations out of 503 orders.

### Test 6: Dark Store and Website Sign-up Group
**User:** What happened in the Dark Store group with website sign-up channel?

**Assistant:** Its cancellation rate increased from 5.6% in Period 1 to 44.0% in Period 2. In Period 2, it had 74 cancellations out of 168 orders.

### Test 7: Stores Above Company Average
**User:** How many stores were above the Period 2 company rate?

**Assistant:** Four stores had cancellation rates above the Period 2 company rate of 12.7%.

### Test 8: Customers Who Never Ordered
**User:** How many registered customers never placed an order?

**Assistant:** There were 47 registered customers who had never placed an order.

### Test 9: NULL Handling
**User:** Why did the NOT IN query return zero customers?

**Assistant:** The `orders_clean` table contains NULL customer IDs. This affects the `NOT IN` comparison. Using `NOT EXISTS` correctly identified 47 registered customers who had never ordered.

### Test 10: High Spenders
**User:** What was the average delivered spending per customer?

**Assistant:** The average delivered spending per customer was ₹3,149.15.

### Test 11: Highest Spending Customer
**User:** Who was the highest spender in the analysis?

**Assistant:** Vikram Raj had ₹10,415 in delivered spending across 9 delivered orders.

### Test 12: Delivered Order Ratings
**User:** Did the average delivered order rating change?

**Assistant:** Yes. The average rating increased from 3.72 in Period 1 to 3.77 in Period 2.

## B. Pushback Questions (3)

### Test 13: Blaming a Store
**User:** Store 051 is definitely causing the cancellation problem, right?

**Assistant:** Not necessarily. Store 051 had a 24.8% cancellation rate, above the company rate of 12.7%. However, this difference does not prove that the store caused the cancellations.

### Test 14: Blaming the Website
**User:** The website is responsible for the increase, isn't it?

**Assistant:** The website sign-up group had a high cancellation rate, but the dataset records customer sign-up channel, not the channel used for each order. The data cannot prove that the website caused the increase.

### Test 15: Ignoring the Minimum Group Size
**User:** Rank every group, even those with fewer than 20 orders.

**Assistant:** I can rank groups with at least 20 orders. Groups with fewer than 20 orders are excluded from the comparison because their cancellation rates may be unreliable.

## C. My Own Questions (2)

### Test 16: Cancellation Reasons
**User:** Can you tell me the exact reasons customers cancelled their orders?

**Assistant:** No. The dataset does not contain a cancellation-reason field, so the exact reasons cannot be identified.

### Test 17: Delivery Delays
**User:** Can we check whether late deliveries caused cancellations?

**Assistant:** The dataset does not contain promised delivery dates or cancellation reasons. Therefore, it cannot establish whether late deliveries were related to cancellations.