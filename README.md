# SQL Payments Analytics

Practice project: analyzing payment data with SQL. The goal is to learn how to measure payment performance (approval rate, decline reasons, declined payment volume) and to write clean, readable queries.

## Dataset

Synthetic data created for learning. No real payment data is used. The sample is small (10 payments, 4 merchants), so the findings below are illustrative, not statistical conclusions.

**payments**

| Column | Description |
|---|---|
| id | Payment attempt ID |
| merchant | Merchant name |
| country | Customer country (UA, PL, DE) |
| card_scheme | visa / mastercard / amex |
| amount | Payment amount |
| status | approved / declined |
| decline_code | Reason for decline (NULL if approved) |
| created_at | Payment date |

**merchants**

| Column | Description |
|---|---|
| merchant | Merchant name |
| industry | Merchant industry |
| signed_at | Contract date |

To create the tables and sample data, run `payments.sql` in any SQLite client (for example, sqliteonline.com).

## Structure

```text
sql-payments-analytics/
├── payments.sql           # tables and sample data
├── 01_filtering.sql       # WHERE, AND/OR, IN, BETWEEN, IS NULL
├── 02_aggregations.sql    # COUNT, SUM, AVG, GROUP BY, HAVING
├── 03_approval_rate.sql   # payment metrics, decline analysis
├── 04_joins.sql           # INNER JOIN, LEFT JOIN
├── sql_cheatsheet.md      # my notes and common mistakes
└── README.md
```

## Example: Approval Rate by Country

```sql
SELECT
    country,
    AVG(CASE WHEN status = 'approved' THEN 1.0 ELSE 0 END) AS approval_rate
FROM payments
GROUP BY country;
```

| country | approval_rate |
|---|---|
| UA | 75% |
| PL | 50% |
| DE | 50% |

## Key Findings (sample data)

- **By country:** Ukraine has the highest approval rate (75%); Poland and Germany are at 50%.
- **By card scheme:** Visa 80%, Mastercard 67%, Amex 0%. Amex is the first segment to investigate.
- **By merchant:** ShopA has the lowest approval rate (50%); ShopB and ShopC are at 67%.
- **By industry:** e-commerce 50%, gaming and subscriptions 67%. Travel has no payments yet.
- **Decline reasons:** `insufficient_funds` is 50% of declines; `do_not_honor` and `suspected_fraud` are 25% each.
- **Declined volume:** Poland has the largest declined amount (174), then Germany (120) and Ukraine (40).

## Topics Covered

- Filtering: WHERE, AND/OR with parentheses, IN, BETWEEN, IS NULL
- Aggregation: COUNT, SUM, AVG, MAX, GROUP BY, HAVING
- Conditional aggregation with CASE WHEN (approval rate)
- JOINs: INNER JOIN, LEFT JOIN (including merchants without payments)
- Handling division by zero with NULLIF
- Basic window function usage (share of each decline code)

## Next Steps

- Practice CTEs and more window functions (ROW_NUMBER, SUM OVER PARTITION BY)
- Analyze payment trends over time
- Reproduce the analysis in Python (pandas)
- Build a dashboard in Tableau Public

## About

Junior analyst in training, interested in payment analytics. Feedback is welcome.
