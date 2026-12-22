USE banking_intelligence;

-- 1. CHECK TOTAL RECORDS
SELECT 'Customers' AS table_name, COUNT(*) AS total_records
FROM customers
UNION ALL
SELECT 'Branches', COUNT(*) FROM branches
UNION ALL
SELECT 'Accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'Transactions', COUNT(*) FROM transactions;

-- 2. CHECK DUPLICATE CUSTOMER IDs
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 3. CHECK DUPLICATE ACCOUNT IDs
SELECT account_id, COUNT(*) AS duplicate_count
FROM accounts
GROUP BY account_id
HAVING COUNT(*) > 1;

-- 4. CHECK DUPLICATE TRANSACTION IDs
SELECT transaction_id, COUNT(*) AS duplicate_count
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

-- 5. CHECK ACCOUNTS WITHOUT CUSTOMERS
SELECT a.*
FROM accounts a
LEFT JOIN customers c
ON a.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 6. CHECK TRANSACTIONS WITHOUT ACCOUNTS
SELECT t.*
FROM transactions t
LEFT JOIN accounts a
ON t.account_id = a.account_id
WHERE a.account_id IS NULL;

-- 7. CHECK INVALID TRANSACTION AMOUNTS
SELECT *
FROM transactions
WHERE transaction_amount <= 0;

-- 8. CHECK MISSING TRANSACTION DATES
SELECT *
FROM transactions
WHERE transaction_date IS NULL;

-- 9. CHECK TRANSACTION STATUS
SELECT transaction_status, COUNT(*) AS total
FROM transactions
GROUP BY transaction_status;
