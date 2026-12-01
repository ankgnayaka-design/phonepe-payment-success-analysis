-- 01. Overall transaction-level success rate
SELECT
    COUNT(*) AS total_transactions,
    SUM(final_status = 'SUCCESS') AS successful_transactions,
    SUM(final_status = 'FAILED') AS failed_transactions,
    ROUND(100 * SUM(final_status = 'SUCCESS') / COUNT(*), 2) AS success_rate_pct
FROM transactions;

-- 02. Daily success rate trend
SELECT
    DATE(transaction_timestamp) AS transaction_date,
    COUNT(*) AS total_transactions,
    ROUND(100 * AVG(final_status = 'SUCCESS'), 2) AS success_rate_pct
FROM transactions
GROUP BY DATE(transaction_timestamp)
ORDER BY transaction_date;

-- 03. Bank-wise success rate
SELECT b.bank_name, COUNT(*) AS total_transactions,
       ROUND(100 * AVG(t.final_status = 'SUCCESS'), 2) AS success_rate_pct
FROM transactions t
JOIN banks b ON t.bank_id = b.bank_id
GROUP BY b.bank_id, b.bank_name
ORDER BY success_rate_pct;

-- 04. Merchant category performance
SELECT m.merchant_category, COUNT(*) AS total_transactions,
       ROUND(100 * AVG(t.final_status = 'SUCCESS'), 2) AS success_rate_pct,
       ROUND(SUM(t.amount_inr), 2) AS transaction_value_inr
FROM transactions t
JOIN merchants m ON t.merchant_id = m.merchant_id
GROUP BY m.merchant_category
ORDER BY total_transactions DESC;

-- 05. Hourly failure pattern
SELECT HOUR(transaction_timestamp) AS transaction_hour,
       COUNT(*) AS total_transactions,
       SUM(final_status = 'FAILED') AS failed_transactions,
       ROUND(100 * AVG(final_status = 'FAILED'), 2) AS failure_rate_pct
FROM transactions
GROUP BY HOUR(transaction_timestamp)
ORDER BY transaction_hour;

-- 06. Failure reasons by attempt (attempt-level denominator)
SELECT response_code, response_description,
       COUNT(*) AS attempt_count,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_of_attempts_pct
FROM payment_attempts
WHERE attempt_status = 'FAILED'
GROUP BY response_code, response_description
ORDER BY attempt_count DESC;

-- 07. Platform comparison
SELECT p.platform_name, COUNT(*) AS total_transactions,
       ROUND(100 * AVG(t.final_status = 'SUCCESS'), 2) AS success_rate_pct
FROM transactions t
JOIN platforms p ON t.platform_id = p.platform_id
GROUP BY p.platform_id, p.platform_name
ORDER BY success_rate_pct DESC;

-- 08. Retry recovery rate: failed first attempt followed by a later successful attempt
WITH first_attempt AS (
    SELECT transaction_id, attempt_status
    FROM payment_attempts
    WHERE attempt_number = 1
),
recovered AS (
    SELECT DISTINCT transaction_id
    FROM payment_attempts
    WHERE attempt_number > 1 AND attempt_status = 'SUCCESS'
)
SELECT
    COUNT(*) AS initially_failed_transactions,
    SUM(r.transaction_id IS NOT NULL) AS recovered_transactions,
    ROUND(100 * SUM(r.transaction_id IS NOT NULL) / COUNT(*), 2) AS retry_recovery_rate_pct
FROM first_attempt f
LEFT JOIN recovered r ON f.transaction_id = r.transaction_id
WHERE f.attempt_status = 'FAILED';

-- 09. Transaction-level latency: average and 95th percentile of attempt latency
WITH ranked_latency AS (
    SELECT latency_ms,
           ROW_NUMBER() OVER (ORDER BY latency_ms) AS rn,
           COUNT(*) OVER () AS total_rows
    FROM payment_attempts
)
SELECT
    ROUND(AVG(latency_ms), 0) AS avg_attempt_latency_ms,
    MAX(CASE WHEN rn = CEIL(total_rows * 0.95) THEN latency_ms END) AS p95_attempt_latency_ms
FROM ranked_latency;

-- 10. Bank x hour: locate concentrated performance issues
SELECT b.bank_name, HOUR(t.transaction_timestamp) AS transaction_hour,
       COUNT(*) AS total_transactions,
       ROUND(100 * AVG(t.final_status = 'SUCCESS'), 2) AS success_rate_pct
FROM transactions t
JOIN banks b ON t.bank_id = b.bank_id
GROUP BY b.bank_name, HOUR(t.transaction_timestamp)
HAVING COUNT(*) >= 20
ORDER BY success_rate_pct ASC, total_transactions DESC;

-- 11. High-value vs standard-value transaction performance
SELECT
    CASE WHEN amount_inr >= 10000 THEN 'High value (>= INR 10,000)'
         ELSE 'Standard value (< INR 10,000)' END AS transaction_segment,
    COUNT(*) AS total_transactions,
    ROUND(100 * AVG(final_status = 'SUCCESS'), 2) AS success_rate_pct
FROM transactions
GROUP BY transaction_segment;

-- 12. Merchant ranking by transaction value
WITH merchant_metrics AS (
    SELECT merchant_id, COUNT(*) AS txn_count,
           SUM(amount_inr) AS total_value_inr,
           AVG(final_status = 'SUCCESS') * 100 AS success_rate_pct
    FROM transactions
    GROUP BY merchant_id
)
SELECT m.merchant_name, m.merchant_category, mm.txn_count,
       ROUND(mm.total_value_inr,2) AS total_value_inr,
       ROUND(mm.success_rate_pct,2) AS success_rate_pct,
       DENSE_RANK() OVER (ORDER BY mm.total_value_inr DESC) AS value_rank
FROM merchant_metrics mm
JOIN merchants m ON mm.merchant_id = m.merchant_id
ORDER BY value_rank;

-- 13. Week-over-week trend (dataset covers a partial month)
SELECT YEARWEEK(transaction_timestamp, 1) AS year_week,
       COUNT(*) AS total_transactions,
       ROUND(100 * AVG(final_status = 'SUCCESS'), 2) AS success_rate_pct
FROM transactions
GROUP BY YEARWEEK(transaction_timestamp, 1)
ORDER BY year_week;

-- 14. Data quality: compare declared attempt_count with actual attempts
SELECT t.transaction_id, t.attempt_count, COUNT(a.attempt_id) AS actual_attempts
FROM transactions t
LEFT JOIN payment_attempts a ON t.transaction_id = a.transaction_id
GROUP BY t.transaction_id, t.attempt_count
HAVING t.attempt_count <> COUNT(a.attempt_id);

-- 15. Check final transaction status against last recorded attempt
WITH last_attempt AS (
    SELECT transaction_id, attempt_status,
           ROW_NUMBER() OVER (PARTITION BY transaction_id ORDER BY attempt_number DESC) AS rn
    FROM payment_attempts
)
SELECT t.transaction_id, t.final_status, la.attempt_status
FROM transactions t
JOIN last_attempt la ON t.transaction_id = la.transaction_id AND la.rn = 1
WHERE t.final_status <> la.attempt_status;
