USE banking_intelligence;

-- 1. TOTAL TRANSACTIONS
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- 2. TOTAL TRANSACTION VALUE
SELECT SUM(transaction_amount) AS total_transaction_amount
FROM transactions;

-- 3. TRANSACTION COUNT BY ACCOUNT
SELECT account_id, COUNT(*) AS transaction_count
FROM transactions
GROUP BY account_id
ORDER BY transaction_count DESC;

-- 4. TOP 10 ACCOUNTS BY TRANSACTION VALUE
SELECT account_id,
       SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY account_id
ORDER BY total_amount DESC
LIMIT 10;

-- 5. DEBIT AND CREDIT ANALYSIS
SELECT transaction_type,
       COUNT(*) AS total_transactions,
       SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY transaction_type;

-- 6. PAYMENT MODE ANALYSIS
SELECT transaction_mode,
       COUNT(*) AS total_transactions,
       SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY transaction_mode;

-- 7. FAILED TRANSACTIONS
SELECT *
FROM transactions
WHERE LOWER(transaction_status) = 'failed';

-- 8. HIGH VALUE TRANSACTIONS
SELECT *
FROM transactions
WHERE transaction_amount >= 50000;

-- 9. DAILY TRANSACTION TREND
SELECT transaction_date,
       COUNT(*) AS total_transactions,
       SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY transaction_date
ORDER BY transaction_date;

-- 10. MONTHLY TRANSACTION TREND
SELECT YEAR(transaction_date) AS year,
       MONTH(transaction_date) AS month,
       COUNT(*) AS total_transactions,
       SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY YEAR(transaction_date), MONTH(transaction_date)
ORDER BY year, month;

-- 11. LOCATION WISE ANALYSIS
SELECT transaction_location,
       COUNT(*) AS total_transactions,
       SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY transaction_location
ORDER BY total_amount DESC;

-- 12. TRANSACTION STATUS DISTRIBUTION
SELECT transaction_status,
       COUNT(*) AS total
FROM transactions
GROUP BY transaction_status;