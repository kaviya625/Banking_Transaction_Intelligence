# Banking Transaction Intelligence – Database Documentation

## 1. Introduction

The Banking Transaction Intelligence project uses MySQL to store and manage structured banking information.

The database is named `banking_intelligence` and contains four main tables: customers, accounts, branches and transactions.

## 2. Database Name

`banking_intelligence`

## 3. Database Tables

### 3.1 Customers Table

Stores customer information.

| Column | Data Type | Key |
|---|---|---|
| customer_id | VARCHAR(50) | Primary Key |
| customer_name | VARCHAR(100) | |
| email | VARCHAR(100) | |
| phone_number | VARCHAR(30) | |
| city | VARCHAR(50) | |
| state | VARCHAR(50) | |
| registration_date | DATE | |

### 3.2 Branches Table

Stores bank branch information.

| Column | Data Type | Key |
|---|---|---|
| branch_id | VARCHAR(50) | Primary Key |
| branch_name | VARCHAR(100) | |
| city | VARCHAR(50) | |
| state | VARCHAR(50) | |
| branch_manager | VARCHAR(100) | |

### 3.3 Accounts Table

Stores customer account information.

| Column | Data Type | Key |
|---|---|---|
| account_id | VARCHAR(50) | Primary Key |
| customer_id | VARCHAR(50) | Foreign Key |
| account_type | VARCHAR(50) | |
| branch_name | VARCHAR(50) | |
| account_open_date | DATE | |
| account_status | VARCHAR(30) | |
| available_balance | DECIMAL(15,2) | |

### 3.4 Transactions Table

Stores banking transaction information.

| Column | Data Type | Key |
|---|---|---|
| transaction_id | VARCHAR(50) | Primary Key |
| account_id | VARCHAR(50) | Foreign Key |
| transaction_date | DATE | |
| transaction_time | TIME | |
| transaction_type | VARCHAR(30) | |
| transaction_amount | DECIMAL(15,2) | |
| transaction_mode | VARCHAR(50) | |
| merchant_name | VARCHAR(150) | |
| transaction_location | VARCHAR(100) | |
| transaction_status | VARCHAR(30) | |

## 4. Primary Keys

Primary keys uniquely identify records.

- customers: customer_id
- branches: branch_id
- accounts: account_id
- transactions: transaction_id

## 5. Foreign Keys

Foreign keys establish relationships between tables.

- accounts.customer_id references customers.customer_id.
- transactions.account_id references accounts.account_id.

## 6. Database Relationships

- One customer can have multiple accounts.
- One account can have multiple transactions.
- Branch information is stored separately in the branches table.
- The account table stores the associated branch name.

## 7. Data Import Order

The cleaned CSV files should be imported in this order:

1. customers_clean.csv
2. branches_clean.csv
3. accounts_clean.csv
4. transactions_clean.csv

This order maintains the customer and account foreign key relationships.

## 8. SQL Operations

The database supports:

- Customer and account information retrieval.
- Transaction amount analysis.
- Transaction status analysis.
- Payment mode analysis.
- Suspicious activity investigation.
- Risk classification.
- Daily and monthly transaction summaries.

## 9. Tools Used

- MySQL
- MySQL Workbench
- SQL
- Visual Studio Code

## 10. Conclusion

The MySQL database provides a structured environment for storing banking datasets and performing transaction investigation.

It supports data validation, suspicious activity detection and risk analysis throughout the project.