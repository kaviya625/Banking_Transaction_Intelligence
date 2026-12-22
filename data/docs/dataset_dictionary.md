# Banking Transaction Intelligence – Dataset Dictionary

## 1. Introduction

This document describes the four datasets used in the Banking Transaction Intelligence project.

The datasets contain customer, account, branch and transaction information.

## 2. Customer Dataset – customers.csv

| Column Name | Description | Data Type |
|---|---|---|
| customer_id | Unique customer identifier | String |
| customer_name | Customer's full name | String |
| email | Customer email address | String |
| phone_number | Customer contact number | String |
| city | Customer city | String |
| state | Customer state | String |
| registration_date | Customer registration date | Date |

## 3. Account Dataset – accounts.csv

| Column Name | Description | Data Type |
|---|---|---|
| account_id | Unique account identifier | String |
| customer_id | Customer linked to the account | String |
| account_type | Type of bank account | String |
| branch_name | Name of the associated branch | String |
| account_open_date | Account opening date | Date |
| account_status | Current account status | String |
| available_balance | Available account balance | Decimal |

## 4. Transaction Dataset – transactions.csv

| Column Name | Description | Data Type |
|---|---|---|
| transaction_id | Unique transaction identifier | String |
| account_id | Account associated with transaction | String |
| transaction_date | Date of transaction | Date |
| transaction_time | Time of transaction | Time |
| transaction_type | Debit or credit transaction | String |
| transaction_amount | Amount involved in transaction | Decimal |
| transaction_mode | Mode of payment | String |
| merchant_name | Merchant involved in transaction | String |
| transaction_location | Location of transaction | String |
| transaction_status | Transaction result or status | String |

## 5. Branch Dataset – branches.csv

| Column Name | Description | Data Type |
|---|---|---|
| branch_id | Unique branch identifier | String |
| branch_name | Bank branch name | String |
| city | Branch city | String |
| state | Branch state | String |
| branch_manager | Branch manager name | String |

## 6. Dataset Relationships

- customer_id connects the customers and accounts datasets.
- account_id connects the accounts and transactions datasets.
- Branch information is maintained in the branches dataset.
- branch_name is used to identify the associated branch in account records.

## 7. Data Types

| Data Type | Usage |
|---|---|
| String | IDs, names and text fields |
| Integer | Count values |
| Decimal | Transaction amounts and balances |
| Date | Transaction and registration dates |
| Time | Transaction times |

## 8. Conclusion

The four datasets provide the basic information required for customer analysis, account management, transaction investigation and suspicious activity detection.