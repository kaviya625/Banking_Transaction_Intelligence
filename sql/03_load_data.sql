USE banking_intelligence;

-- IMPORT ORDER
-- 1. customers_clean.csv  -> customers
-- 2. branches_clean.csv   -> branches
-- 3. accounts_clean.csv   -> accounts
-- 4. transactions_clean.csv -> transactions

-- CHECK IMPORTED ROW COUNTS

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_branches
FROM branches;

SELECT COUNT(*) AS total_accounts
FROM accounts;

SELECT COUNT(*) AS total_transactions
FROM transactions;