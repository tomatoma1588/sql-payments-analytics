-- ============================================
-- 03 Approval rate and payment metrics
-- Table: payments
-- Dialect: SQLite
-- Pattern: AVG(CASE WHEN status = 'approved' THEN 1.0 ELSE 0 END)
-- ============================================

-- 1. Approval rate per country
-- Comment: Uses conditional AVG with 1.0/0 to calculate the approval ratio per country.
SELECT
    country,
    AVG(CASE WHEN status = 'approved' THEN 1.0 ELSE 0 END) AS approval_rate
FROM payments
GROUP BY country;

-- 2. Approval rate per card scheme, worst to best
-- Comment: Calculates approval rate per card scheme and orders ascending from lowest to highest.
SELECT
    card_scheme,
    AVG(CASE WHEN status = 'approved' THEN 1.0 ELSE 0 END) AS approval_rate
FROM payments
GROUP BY card_scheme
ORDER BY approval_rate ASC;

-- 3. Approval rate per merchant
-- Comment: Compares approval performance across merchants sorted from worst to best.
SELECT
    merchant,
    AVG(CASE WHEN status = 'approved' THEN 1.0 ELSE 0 END) AS approval_rate
FROM payments
GROUP BY merchant
ORDER BY approval_rate ASC;

-- 4. Approval rate per country and card scheme
-- Comment: Breaks down approval rates across two dimensions: country and card scheme.
SELECT
    country,
    card_scheme,
    AVG(CASE WHEN status = 'approved' THEN 1.0 ELSE 0 END) AS approval_rate
FROM payments
GROUP BY country, card_scheme;

-- 5. Share of each decline code among declines (%)
-- Comment: Uses a window function SUM(COUNT(*)) OVER () to compute each decline reason's percentage share.
SELECT
    decline_code,
    COUNT(*) AS declined_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM payments
WHERE status = 'declined'
  AND decline_code IS NOT NULL
GROUP BY decline_code
ORDER BY percentage DESC;

-- 6. Declined payment volume per country
-- Comment: Sums only declined transaction amounts per country while keeping countries with 0 declines.
SELECT
    country,
    SUM(CASE WHEN status = 'declined' THEN amount ELSE 0 END) AS declined_amount
FROM payments
GROUP BY country
ORDER BY declined_amount DESC;

-- 7. Daily approval rate (%)
-- Comment: Groups payments by calendar date and expresses the daily approval rate as a percentage.
SELECT
    DATE(created_at) AS payment_date,
    ROUND(COUNT(CASE WHEN status = 'approved' THEN 1 END) * 100.0 / COUNT(*), 2) AS approval_rate
FROM payments
GROUP BY DATE(created_at)
ORDER BY payment_date;

-- ============================================
-- Takeaway:
-- Approval rate is lowest for Amex (0%) and ShopA (50%), mainly because of
-- insufficient_funds (50% of all declines) and suspected_fraud on high-value attempts.
-- Conditional AVG/SUM and window functions make it easy to track conversion rates and
-- revenue loss across countries, schemes, and dates.
-- ============================================
