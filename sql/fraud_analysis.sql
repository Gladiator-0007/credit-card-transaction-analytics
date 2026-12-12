-- ============================================================
-- CREDIT CARD TRANSACTION ANALYTICS
-- SQL ANALYSIS
-- ============================================================


-- ============================================================
-- 1. DATABASE SETUP
-- ============================================================

USE fraud_analytics;


-- ============================================================
-- 2. DATA VALIDATION
-- ============================================================

-- Check total number of transactions
SELECT COUNT(*) AS total_rows
FROM transactions;


-- Check table structure
DESCRIBE transactions;


-- Check fraud distribution
SELECT
    is_fraud,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY is_fraud;


-- ============================================================
-- 3. DATA QUALITY CHECKS
-- ============================================================

-- Check for duplicate transaction IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT trans_num) AS unique_transactions,
    COUNT(*) - COUNT(DISTINCT trans_num) AS duplicate_transactions
FROM transactions;


-- Overall fraud summary
-- Overall fraud summary
SELECT
    COUNT(*) AS total_rows,
    SUM(is_fraud = 1) AS fraud_transactions,
    SUM(is_fraud = 0) AS legitimate_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage
FROM transactions;


-- ============================================================
-- 4. FRAUD OVERVIEW
-- ============================================================

-- Compare transaction amounts for fraud vs legitimate transactions
SELECT
    is_fraud,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amt), 2) AS total_amount,
    ROUND(AVG(amt), 2) AS average_amount
FROM transactions
GROUP BY is_fraud;

-- ============================================================
-- QUERY 5: Fraud by Transaction Category
-- ============================================================

SELECT
    category,
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage
FROM fraud_analytics.transactions
GROUP BY category
ORDER BY fraud_transactions DESC;


-- ============================================================
-- QUERY 6: Fraud by Gender
-- ============================================================

SELECT
    gender,
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage
FROM fraud_analytics.transactions
GROUP BY gender
ORDER BY fraud_transactions DESC;


-- ============================================================
-- QUERY 7: Fraud by State
-- ============================================================

SELECT
    state,
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage
FROM fraud_analytics.transactions
GROUP BY state
ORDER BY fraud_transactions DESC;


-- ============================================================
-- QUERY 8: Fraud by Transaction Hour
-- ============================================================

SELECT
    HOUR(trans_date_trans_time) AS transaction_hour,
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage
FROM fraud_analytics.transactions
GROUP BY HOUR(trans_date_trans_time)
ORDER BY transaction_hour;

-- ============================================================
-- QUERY 9: Fraud by Day of Week
-- ============================================================

SELECT
    DAYNAME(trans_date_trans_time) AS day_of_week,
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage
FROM fraud_analytics.transactions
GROUP BY DAYOFWEEK(trans_date_trans_time), DAYNAME(trans_date_trans_time)
ORDER BY DAYOFWEEK(trans_date_trans_time);



-- ============================================================
-- QUERY 10: Fraud by Transaction Amount
-- ============================================================

SELECT
    is_fraud,
    COUNT(*) AS transaction_count,
    ROUND(MIN(amt), 2) AS minimum_amount,
    ROUND(MAX(amt), 2) AS maximum_amount,
    ROUND(AVG(amt), 2) AS average_amount,
    ROUND(
        (SELECT AVG(amt)
         FROM fraud_analytics.transactions
         WHERE is_fraud = 0),
        2
    ) AS overall_legitimate_average
FROM fraud_analytics.transactions
GROUP BY is_fraud;

-- ============================================================
-- QUERY 11: High-Value Fraud Transactions
-- ============================================================

SELECT
    COUNT(*) AS total_fraud_transactions,

    SUM(amt >= 100) AS fraud_over_100,
    SUM(amt >= 250) AS fraud_over_250,
    SUM(amt >= 500) AS fraud_over_500,
    SUM(amt >= 1000) AS fraud_over_1000

FROM fraud_analytics.transactions
WHERE is_fraud = 1;



-- ============================================================
-- QUERY 12: Fraud Rate by Transaction Amount Range
-- ============================================================

SELECT
    CASE
        WHEN amt < 50 THEN 'Under $50'
        WHEN amt < 100 THEN '$50 - $99'
        WHEN amt < 250 THEN '$100 - $249'
        WHEN amt < 500 THEN '$250 - $499'
        WHEN amt < 1000 THEN '$500 - $999'
        ELSE '$1000+'
    END AS amount_range,

    COUNT(*) AS total_transactions,

    SUM(is_fraud = 1) AS fraud_transactions,

    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage

FROM fraud_analytics.transactions

GROUP BY
    CASE
        WHEN amt < 50 THEN 'Under $50'
        WHEN amt < 100 THEN '$50 - $99'
        WHEN amt < 250 THEN '$100 - $249'
        WHEN amt < 500 THEN '$250 - $499'
        WHEN amt < 1000 THEN '$500 - $999'
        ELSE '$1000+'
    END

ORDER BY
    MIN(amt);
    
-- ============================================================
-- QUERY 13: Top Merchants by Fraud Transactions
-- ============================================================

SELECT
    merchant,
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage
FROM fraud_analytics.transactions
GROUP BY merchant
HAVING fraud_transactions > 0
ORDER BY fraud_transactions DESC
LIMIT 15;

-- ============================================================
-- 14. Fraud Analysis By Age Group
-- ============================================================

SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) < 20 THEN 'Under 20'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 20 AND 29 THEN '20-29'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 30 AND 39 THEN '30-39'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 40 AND 49 THEN '40-49'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 50 AND 59 THEN '50-59'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 60 AND 69 THEN '60-69'
        ELSE '70+'
    END AS age_group,

    COUNT(*) AS total_transactions,

    SUM(is_fraud = 1) AS fraud_transactions,

    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage

FROM fraud_analytics.transactions

GROUP BY age_group

ORDER BY fraud_percentage DESC;


-- ============================================================
-- 15. Fraud vs Legitimate Transaction Amount
-- ============================================================

SELECT
    is_fraud,
    COUNT(*) AS transaction_count,
    ROUND(AVG(amt), 2) AS average_amount,
    ROUND(MIN(amt), 2) AS minimum_amount,
    ROUND(MAX(amt), 2) AS maximum_amount,
    ROUND(SUM(amt), 2) AS total_amount
FROM fraud_analytics.transactions
GROUP BY is_fraud
ORDER BY is_fraud;



-- ============================================================
-- 16. High-Value Fraud by Transaction Hour
-- ============================================================

SELECT
    HOUR(trans_date_trans_time) AS transaction_hour,
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage,
    ROUND(AVG(CASE WHEN is_fraud = 1 THEN amt END), 2) AS avg_fraud_amount
FROM fraud_analytics.transactions
GROUP BY HOUR(trans_date_trans_time)
ORDER BY fraud_percentage DESC;

-- ============================================================
-- 17. Fraud by Category and Transaction Amount
-- ============================================================

SELECT
    category,
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage,
    ROUND(
        AVG(CASE WHEN is_fraud = 1 THEN amt END),
        2
    ) AS avg_fraud_amount,
    ROUND(
        SUM(CASE WHEN is_fraud = 1 THEN amt ELSE 0 END),
        2
    ) AS total_fraud_amount
FROM fraud_analytics.transactions
GROUP BY category
ORDER BY fraud_percentage DESC;


-- ============================================================
-- 18. Merchants with Highest Fraudulent Transaction Value
-- ============================================================

SELECT
    merchant,
    COUNT(*) AS fraud_transactions,
    ROUND(SUM(amt), 2) AS total_fraud_amount,
    ROUND(AVG(amt), 2) AS avg_fraud_amount
FROM fraud_analytics.transactions
WHERE is_fraud = 1
GROUP BY merchant
ORDER BY total_fraud_amount DESC
LIMIT 15;


-- ============================================================
-- 19. High-Value Fraud During High-Risk Hours
-- ============================================================

SELECT
    HOUR(trans_date_trans_time) AS transaction_hour,
    COUNT(*) AS high_value_fraud_transactions,
    ROUND(SUM(amt), 2) AS total_fraud_amount,
    ROUND(AVG(amt), 2) AS average_fraud_amount
FROM fraud_analytics.transactions
WHERE is_fraud = 1
  AND amt >= 500
GROUP BY HOUR(trans_date_trans_time)
ORDER BY total_fraud_amount DESC;


-- ============================================================
-- 20. High-Value Fraud by Category
-- ============================================================

SELECT
    category,
    COUNT(*) AS high_value_fraud_transactions,
    ROUND(SUM(amt), 2) AS total_fraud_amount,
    ROUND(AVG(amt), 2) AS average_fraud_amount,
    ROUND(MIN(amt), 2) AS minimum_fraud_amount,
    ROUND(MAX(amt), 2) AS maximum_fraud_amount
FROM fraud_analytics.transactions
WHERE is_fraud = 1
  AND amt >= 500
GROUP BY category
ORDER BY total_fraud_amount DESC;


-- ============================================================
-- 21. Fraud Risk Pattern: Time + Amount
-- ============================================================

SELECT
    CASE
        WHEN HOUR(trans_date_trans_time) BETWEEN 22 AND 23
             AND amt >= 500
            THEN 'High Risk: Late Night + High Value'

        WHEN HOUR(trans_date_trans_time) BETWEEN 0 AND 3
             AND amt >= 500
            THEN 'High Risk: Early Morning + High Value'

        WHEN amt >= 500
            THEN 'High Value'

        WHEN HOUR(trans_date_trans_time) BETWEEN 22 AND 23
            THEN 'Late Night'

        WHEN HOUR(trans_date_trans_time) BETWEEN 0 AND 3
            THEN 'Early Morning'

        ELSE 'Other'
    END AS risk_pattern,

    COUNT(*) AS total_transactions,

    SUM(is_fraud = 1) AS fraud_transactions,

    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage,

    ROUND(
        AVG(amt),
        2
    ) AS average_transaction_amount

FROM fraud_analytics.transactions

GROUP BY risk_pattern

ORDER BY fraud_percentage DESC;


-- ============================================================
-- 22. Dashboard KPI Summary
-- ============================================================

SELECT
    COUNT(*) AS total_transactions,

    SUM(is_fraud = 1) AS total_fraud_transactions,

    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS overall_fraud_rate,

    ROUND(
        SUM(CASE WHEN is_fraud = 1 THEN amt ELSE 0 END),
        2
    ) AS total_fraud_amount,

    ROUND(
        AVG(CASE WHEN is_fraud = 1 THEN amt END),
        2
    ) AS average_fraud_amount

FROM fraud_analytics.transactions;