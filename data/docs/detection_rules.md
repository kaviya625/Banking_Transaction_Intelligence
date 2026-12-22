# Suspicious Activity Detection Rules

## 1. Introduction

Suspicious Activity Detection is used to identify unusual banking transaction patterns that may require further investigation.

The project uses predefined SQL and Python rules to detect potentially suspicious activities.

## 2. Detection Rules

### Rule 1: High-Value Transactions

**Description:** Identifies transactions involving unusually large amounts.

**Condition:**
- Transaction amount greater than or equal to ₹50,000.

**Risk Level:** High alert.

### Rule 2: High Transaction Frequency

**Description:** Identifies accounts performing too many transactions in a single day.

**Condition:**
- More than 10 transactions from the same account on the same day.

**Risk Level:** High.

### Rule 3: Rapid Multiple Transactions

**Description:** Detects multiple transactions performed within a short time interval.

**Condition:**
- Two or more transactions from the same account within 10 minutes.

**Risk Level:** Medium.

### Rule 4: Transactions from Inactive Accounts

**Description:** Identifies transactions performed using inactive, blocked or closed accounts.

**Condition:**
- Account status is inactive, blocked or closed.

**Risk Level:** High.

### Rule 5: Repeated Failed Transactions

**Description:** Identifies accounts with repeated failed transaction attempts.

**Condition:**
- Three or more failed transactions from the same account.

**Risk Level:** Medium.

### Rule 6: Unusually Large Transactions

**Description:** Identifies transactions significantly larger than the account's average transaction amount.

**Condition:**
- Transaction amount is greater than three times the account's average transaction amount.

**Risk Level:** Medium.

## 3. Detection Summary

| Rule | Detection Condition | Risk Level |
|---|---|---|
| R01 | Amount >= ₹50,000 | High alert |
| R02 | More than 10 transactions per day | High |
| R03 | Multiple transactions within 10 minutes | Medium |
| R04 | Transaction from inactive account | High |
| R05 | Three or more failed transactions | Medium |
| R06 | Amount greater than 3 times account average | Medium |

## 4. Detection Process

1. Collect cleaned transaction data.
2. Validate transaction details.
3. Analyze transaction amounts and frequency.
4. Apply suspicious activity detection rules.
5. Identify transactions matching the conditions.
6. Assign investigation priority.
7. Generate suspicious activity reports.

## 5. Technologies Used

- Python
- Pandas
- MySQL
- SQL

## 6. Expected Outcome

The detection rules help identify unusual transaction patterns and highlight accounts or transactions that may require additional investigation.

## 7. Important Note

These rules are project-defined detection conditions. A flagged transaction does not necessarily indicate fraud. Further investigation is required before reaching any conclusion.