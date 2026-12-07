-- ============================================
-- 01 Filtering: WHERE, AND/OR, IN, BETWEEN
-- Table: payments
-- Dialect: SQLite
-- ============================================

-- 1. All payments from Ukraine
-- Comment: Simple equality filter by country.
SELECT *
FROM payments
WHERE country = 'UA';

-- 2. Payments with amount > 50, sorted by amount (high to low)
-- Comment: Strict inequality filter with descending sort on amount.
SELECT *
FROM payments
WHERE amount > 50
ORDER BY amount DESC;

-- 3. Approved payments with amount between 20 and 60 inclusive, sorted by amount DESC
-- Comment: Combines status filter with inclusive range check via BETWEEN.
SELECT *
FROM payments
WHERE status = 'approved'
  AND amount BETWEEN 20 AND 60
ORDER BY amount DESC;

-- 4. Declined payments, not visa, amount at least 40
-- Comment: Uses <> for exclusion and >= for "at least" condition.
SELECT *
FROM payments
WHERE status = 'declined'
  AND card_scheme <> 'visa'
  AND amount >= 40
ORDER BY amount DESC;

-- 5. Approved payments from UA or PL with amount < 20 or > 50
-- Comment: IN simplifies multiple OR checks; parentheses keep OR logic explicit.
SELECT *
FROM payments
WHERE status = 'approved'
  AND country IN ('UA', 'PL')
  AND (amount < 20 OR amount > 50);

-- 6. Payments where decline_code is NULL
-- Comment: NULL values require IS NULL rather than = NULL.
SELECT *
FROM payments
WHERE decline_code IS NULL;

-- ============================================
-- Takeaway:
-- Filtering with WHERE, IN, BETWEEN, and proper parentheses makes multi-condition
-- queries clear and predictable. Always check NULL values with IS NULL and keep
-- comparison operators and sorting explicit.
-- ============================================
