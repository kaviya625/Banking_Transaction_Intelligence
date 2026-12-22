USE banking_intelligence;

-- 1. CUSTOMERS TABLE
CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(30),
    city VARCHAR(50),
    state VARCHAR(50),
    registration_date DATE
);

-- 2. BRANCHES TABLE
CREATE TABLE IF NOT EXISTS branches (
    branch_id VARCHAR(50) PRIMARY KEY,
    branch_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    branch_manager VARCHAR(100)
);

-- 3. ACCOUNTS TABLE
CREATE TABLE IF NOT EXISTS accounts (
    account_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    account_type VARCHAR(50),
    branch_name VARCHAR(100),
    account_open_date DATE,
    account_status VARCHAR(30),
    available_balance DECIMAL(15,2),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 4. TRANSACTIONS TABLE
CREATE TABLE IF NOT EXISTS transactions (
    transaction_id VARCHAR(50) PRIMARY KEY,
    account_id VARCHAR(50),
    transaction_date DATE,
    transaction_time TIME,
    transaction_type VARCHAR(30),
    transaction_amount DECIMAL(15,2),
    transaction_mode VARCHAR(50),
    merchant_name VARCHAR(150),
    transaction_location VARCHAR(100),
    transaction_status VARCHAR(30),
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);

-- VERIFY TABLES
SHOW TABLES;