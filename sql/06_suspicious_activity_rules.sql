USE banking_intelligence;

-- RULE 1: HIGH VALUE TRANSACTIONS (>= 50000)
SELECT
    transaction_id,
    account_id,
    transaction_amount,
    transaction_date,
    'HIGH VALUE TRANSACTION' AS alert_reason,
    'HIGH' AS risk_level
FROM transactions
WHERE transaction_amount >= 50000;


-- RULE 2: MORE THAN 10 TRANSACTIONS PER DAY
SELECT
    account_id,
    transaction_date,
    COUNT(*) AS transaction_count,
    'UNUSUAL DAILY TRANSACTION FREQUENCY' AS alert_reason,
    'HIGH' AS risk_level
FROM transactions
GROUP BY account_id, transaction_date
HAVING COUNT(*) > 10;


-- RULE 3: MULTIPLE TRANSACTIONS WITHIN 10 MINUTES
SELECT
    t1.account_id,
    t1.transaction_id AS transaction_1,
    t2.transaction_id AS transaction_2,
    t1.transaction_date,
    t1.transaction_time AS time_1,
    t2.transaction_time AS time_2,
    'MULTIPLE RAPID TRANSACTIONS' AS alert_reason,
    'MEDIUM' AS risk_level
FROM transactions t1
JOIN transactions t2
    ON t1.account_id = t2.account_id
    AND t1.transaction_date = t2.transaction_date
    AND t1.transaction_id < t2.transaction_id
    AND ABS(TIMESTAMPDIFF(
        MINUTE,
        TIMESTAMP(t1.transaction_date, t1.transaction_time),
        TIMESTAMP(t2.transaction_date, t2.transaction_time)
    )) <= 10;


-- RULE 4: TRANSACTIONS FROM INACTIVE OR BLOCKED ACCOUNTS
SELECT
    t.transaction_id,
    t.account_id,
    a.account_status,
    t.transaction_amount,
    'TRANSACTION FROM INACTIVE ACCOUNT' AS alert_reason,
    'HIGH' AS risk_level
FROM transactions t
JOIN accounts a
    ON t.account_id = a.account_id
WHERE LOWER(a.account_status) IN ('inactive', 'blocked', 'closed');


-- RULE 5: REPEATED FAILED TRANSACTIONS
SELECT
    account_id,
    COUNT(*) AS failed_count,
    'REPEATED FAILED TRANSACTIONS' AS alert_reason,
    'MEDIUM' AS risk_level
FROM transactions
WHERE LOWER(transaction_status) = 'failed'
GROUP BY account_id
HAVING COUNT(*) >= 3;


-- RULE 6: LARGE TRANSACTIONS ABOVE ACCOUNT AVERAGE
SELECT
    t.transaction_id,
    t.account_id,
    t.transaction_amount,
    avg_data.average_amount,
    'TRANSACTION ABOVE ACCOUNT AVERAGE' AS alert_reason,
    'MEDIUM' AS risk_level
FROM transactions t
JOIN (
    SELECT account_id,
           AVG(transaction_amount) AS average_amount
    FROM transactions
    GROUP BY account_id
) avg_data
ON t.account_id = avg_data.account_id
WHERE t.transaction_amount > 3 * avg_data.average_amount;