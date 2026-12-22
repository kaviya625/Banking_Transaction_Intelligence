USE banking_intelligence;

-- 1. RISK CLASSIFICATION FOR HIGH VALUE TRANSACTIONS
SELECT
    transaction_id,
    account_id,
    transaction_amount,
    CASE
        WHEN transaction_amount >= 100000 THEN 'HIGH'
        WHEN transaction_amount >= 50000 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS risk_level
FROM transactions;


-- 2. ACCOUNT-WISE RISK SUMMARY
SELECT
    account_id,
    COUNT(*) AS total_transactions,
    SUM(transaction_amount) AS total_amount,
    SUM(
        CASE
            WHEN transaction_amount >= 50000 THEN 1
            ELSE 0
        END
    ) AS high_value_transactions,
    SUM(
        CASE
            WHEN LOWER(transaction_status) = 'failed' THEN 1
            ELSE 0
        END
    ) AS failed_transactions
FROM transactions
GROUP BY account_id
ORDER BY high_value_transactions DESC,
         failed_transactions DESC;


-- 3. OVERALL TRANSACTION RISK SUMMARY
SELECT
    CASE
        WHEN transaction_amount >= 100000 THEN 'HIGH'
        WHEN transaction_amount >= 50000 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS risk_level,
    COUNT(*) AS total_transactions,
    SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY risk_level;


-- 4. CUSTOMER-WISE RISK SUMMARY
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(t.transaction_id) AS total_transactions,
    COALESCE(SUM(t.transaction_amount), 0) AS total_amount,
    SUM(
        CASE
            WHEN t.transaction_amount >= 50000 THEN 1
            ELSE 0
        END
    ) AS high_value_transactions
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name
ORDER BY high_value_transactions DESC;


-- 5. FAILED TRANSACTION RISK SUMMARY
SELECT
    account_id,
    COUNT(*) AS failed_transactions,
    SUM(transaction_amount) AS failed_amount
FROM transactions
WHERE LOWER(transaction_status) = 'failed'
GROUP BY account_id
ORDER BY failed_transactions DESC;


-- 6. DAILY HIGH-RISK TRANSACTION SUMMARY
SELECT
    transaction_date,
    COUNT(*) AS high_risk_count,
    SUM(transaction_amount) AS high_risk_amount
FROM transactions
WHERE transaction_amount >= 50000
GROUP BY transaction_date
ORDER BY transaction_date;