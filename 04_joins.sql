-- ============================================
-- 04 JOINs: INNER JOIN, LEFT JOIN
-- Tables: payments p, merchants m
-- INNER JOIN: only rows that match on both sides
-- LEFT JOIN: all rows from the left table, NULL where there is no match
-- ============================================

-- 1. Payments with the merchant's industry (INNER JOIN)
SELECT
    p.*,
    m.industry
FROM payments AS p
INNER JOIN merchants AS m
    ON p.merchant = m.merchant;


-- 2. Approved payments with industry (id, merchant, amount, industry)
SELECT
    p.id,
    p.merchant,
    p.amount,
    m.industry
FROM payments AS p
INNER JOIN merchants AS m
    ON p.merchant = m.merchant
WHERE p.status = 'approved';


-- 3. All merchants and their number of payments, including merchants with 0 (LEFT JOIN)
-- ShopD must show 0. Try the same query with INNER JOIN and compare.
SELECT
    m.merchant,
    COUNT(p.id) AS payments_count
FROM merchants AS m
LEFT JOIN payments AS p
    ON m.merchant = p.merchant
GROUP BY m.merchant
ORDER BY payments_count DESC, m.merchant;


-- 4. Merchants with no payments at all (LEFT JOIN + WHERE ... IS NULL)
SELECT
    m.merchant,
    m.industry
FROM merchants AS m
LEFT JOIN payments AS p
    ON m.merchant = p.merchant
WHERE p.id IS NULL;


-- 5. Approval rate per industry
SELECT
    m.industry,
    COUNT(p.id) AS total_payments,
    COUNT(CASE WHEN p.status = 'approved' THEN 1 END) AS approved_payments,
    ROUND(
        100.0 * COUNT(CASE WHEN p.status = 'approved' THEN 1 END) / NULLIF(COUNT(p.id), 0),
        2
    ) AS approval_rate_pct
FROM merchants AS m
LEFT JOIN payments AS p
    ON m.merchant = p.merchant
GROUP BY m.industry
ORDER BY approval_rate_pct DESC;
