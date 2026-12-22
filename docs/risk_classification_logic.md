# Risk Classification Logic

## 1. Introduction

Risk classification is used to identify banking transactions that may require further investigation.

Transactions are categorized into three risk levels: Low, Medium and High.

## 2. Risk Levels

### High Risk
Transactions that show potentially serious suspicious activity.

Conditions:
- Transaction amount is equal to or greater than ₹100,000.
- Transactions from inactive, blocked or closed accounts.
- More than 10 transactions from the same account in one day.

### Medium Risk
Transactions that show unusual patterns and require attention.

Conditions:
- Transaction amount is equal to or greater than ₹50,000 but below ₹100,000.
- Multiple transactions within 10 minutes.
- Three or more failed transactions from the same account.
- Transaction amount is more than three times the account's average transaction amount.

### Low Risk
Transactions that do not meet the defined Medium or High risk conditions.

## 3. Risk Classification Table

| Risk Level | Description |
|---|---|
| High | Serious suspicious transaction patterns |
| Medium | Unusual transaction patterns |
| Low | No defined suspicious pattern detected |

## 4. Risk Assessment Process

1. Collect transaction records.
2. Validate transaction information.
3. Analyze transaction amounts and frequency.
4. Identify suspicious transaction patterns.
5. Apply predefined detection rules.
6. Assign risk levels.
7. Generate risk summaries and reports.

## 5. Tools Used

- Python
- MySQL
- SQL
- Power BI

## 6. Expected Outcome

The risk classification process helps identify transactions that need further investigation and supports better monitoring of banking activities.

## 7. Important Note

Risk classification is based on predefined project rules. A high-risk or medium-risk transaction does not automatically indicate fraud. Further investigation is required.