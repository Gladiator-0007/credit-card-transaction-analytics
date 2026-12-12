USE fraud_analytics;

-- ============================================================
-- CREDIT CARD TRANSACTION ANALYTICS
-- SQL BUSINESS ANALYSIS
-- ============================================================


-- ============================================================
-- 1. OVERALL TRANSACTION & FRAUD OVERVIEW
-- Business Question:
-- How many transactions are there, and how much fraud occurred?
-- ============================================================

SELECT
    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,
    SUM(is_fraud = 0) AS legitimate_transactions,
    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage
FROM fraud_analytics.transactions;


-- ============================================================
-- 2. FRAUD BY TRANSACTION CATEGORY
-- Business Question:
-- Which transaction categories have the highest fraud rates?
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
ORDER BY fraud_percentage DESC;


-- ============================================================
-- 3. FRAUD BY GENDER
-- Business Question:
-- Does fraud rate differ between male and female customers?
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
ORDER BY fraud_percentage DESC;


-- ============================================================
-- 4. FRAUD BY STATE
-- Business Question:
-- Which states have the highest fraud rates?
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
ORDER BY fraud_percentage DESC;


-- ============================================================
-- 5. FRAUD BY TRANSACTION HOUR
-- Business Question:
-- At what hours does fraud occur most frequently?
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
ORDER BY fraud_percentage DESC;


-- ============================================================
-- 6. FRAUD BY DAY OF WEEK
-- Business Question:
-- Which days of the week have higher fraud rates?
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
-- 7. FRAUD BY TRANSACTION AMOUNT
-- Business Question:
-- How does fraud rate change with transaction value?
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
-- 8. FRAUD FINANCIAL IMPACT
-- Business Question:
-- How much money is associated with fraudulent transactions?
-- ============================================================

SELECT
    is_fraud,
    COUNT(*) AS transaction_count,
    ROUND(AVG(amt), 2) AS average_amount,
    ROUND(MIN(amt), 2) AS minimum_amount,
    ROUND(MAX(amt), 2) AS maximum_amount,
    ROUND(SUM(amt), 2) AS total_amount
FROM fraud_analytics.transactions
GROUP BY is_fraud;


-- ============================================================
-- 9. FRAUD FINANCIAL IMPACT BY CATEGORY
-- Business Question:
-- Which categories contribute the most financial fraud exposure?
-- ============================================================

SELECT
    category,
    SUM(is_fraud = 1) AS fraud_transactions,
    ROUND(
        SUM(CASE WHEN is_fraud = 1 THEN amt ELSE 0 END),
        2
    ) AS total_fraud_amount,
    ROUND(
        AVG(CASE WHEN is_fraud = 1 THEN amt END),
        2
    ) AS average_fraud_amount
FROM fraud_analytics.transactions
GROUP BY category
ORDER BY total_fraud_amount DESC;


-- ============================================================
-- 10. AGE GROUP FRAUD ANALYSIS
-- Business Question:
-- Which customer age groups show higher fraud rates?
-- ============================================================

SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) < 20
            THEN 'Under 20'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 20 AND 29
            THEN '20-29'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 30 AND 39
            THEN '30-39'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 40 AND 49
            THEN '40-49'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 50 AND 59
            THEN '50-59'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 60 AND 69
            THEN '60-69'
        ELSE '70+'
    END AS age_group,

    COUNT(*) AS total_transactions,
    SUM(is_fraud = 1) AS fraud_transactions,

    ROUND(
        SUM(is_fraud = 1) * 100.0 / COUNT(*),
        2
    ) AS fraud_percentage

FROM fraud_analytics.transactions

GROUP BY
    CASE
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) < 20
            THEN 'Under 20'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 20 AND 29
            THEN '20-29'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 30 AND 39
            THEN '30-39'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 40 AND 49
            THEN '40-49'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 50 AND 59
            THEN '50-59'
        WHEN TIMESTAMPDIFF(YEAR, dob, trans_date_trans_time) BETWEEN 60 AND 69
            THEN '60-69'
        ELSE '70+'
    END

ORDER BY fraud_percentage DESC;