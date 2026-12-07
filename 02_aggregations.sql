-- ============================================
-- 02 Aggregations: COUNT, SUM, AVG, GROUP BY, HAVING
-- Table: payments
-- Dialect: SQLite
-- Order of writing:   SELECT, FROM, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT
-- Order of execution: FROM, WHERE, GROUP BY, HAVING, SELECT, ORDER BY, LIMIT
-- ============================================

-- 1. Total number of payments
-- Comment: COUNT(*) counts all rows in the table regardless of NULLs.
SELECT
    COUNT(*) AS total_payments
FROM payments;

-- 2. Number of approved and declined payments
-- Comment: Conditional COUNT with CASE WHEN splits statuses into separate columns.
SELECT
    COUNT(CASE WHEN status = 'approved' THEN 1 END) AS approved_count,
    COUNT(CASE WHEN status = 'declined' THEN 1 END) AS declined_count
FROM payments;

-- 3. Average and maximum payment amount
-- Comment: Rounds the average amount to an integer and finds the highest value.
SELECT
    ROUND(AVG(amount), 0) AS average_pay,
    MAX(amount) AS max_pay
FROM payments;

-- 4. Number of payments per country
-- Comment: Groups rows by country and counts payment attempts in each group.
SELECT
    country,
    COUNT(*) AS payment_count
FROM payments
GROUP BY country;

-- 5. Number of declines per decline_code (exclude NULL)
-- Comment: Filters declined rows and explicitly excludes NULL decline codes before grouping.
SELECT
    decline_code,
    COUNT(*) AS decline_count
FROM payments
WHERE status = 'declined'
  AND decline_code IS NOT NULL
GROUP BY decline_code;

-- 6. Sum of approved payments per merchant
-- Comment: Filters approved payments first, then sums amount by merchant.
SELECT
    merchant,
    SUM(amount) AS total_approved_amount
FROM payments
WHERE status = 'approved'
GROUP BY merchant;

-- 7. Count and average amount per card scheme (use clear aliases, no spaces)
-- Comment: Aggregates volume and average ticket size per card scheme with clean aliases.
SELECT
    card_scheme,
    COUNT(*) AS card_scheme_count,
    AVG(amount) AS average_amount_scheme
FROM payments
GROUP BY card_scheme;

-- 8. Countries with at least 2 approved payments
-- Comment: Filters approved rows with WHERE, aggregates by country, then filters groups with HAVING.
SELECT
    country,
    COUNT(*) AS count_approved_payments
FROM payments
WHERE status = 'approved'
GROUP BY country
HAVING COUNT(*) >= 2;

-- 9. Countries with more than 2 payments
-- Comment: Uses HAVING because aggregate conditions cannot be placed in WHERE.
SELECT
    country,
    COUNT(*) AS payments_count
FROM payments
GROUP BY country
HAVING COUNT(*) > 2;

-- ============================================
-- Takeaway:
-- GROUP BY summarizes data into meaningful groups, while WHERE filters individual
-- rows before aggregation and HAVING filters aggregated groups afterward. Using
-- conditional aggregation and clear aliases keeps summary queries easy to read.
-- ============================================
