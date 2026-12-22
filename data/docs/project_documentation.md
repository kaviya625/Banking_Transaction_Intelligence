# Banking Transaction Intelligence – Project Documentation

## 1. Project Overview

Banking Transaction Intelligence is a data analytics project that analyzes banking transactions and identifies unusual financial activities using Python, MySQL, SQL and Power BI.

## 2. Project Architecture

The project follows a structured data processing workflow:

Raw Data → Data Cleaning → Database Storage → Transaction Analysis → Suspicious Activity Detection → Risk Classification → Dashboard Visualization

## 3. Project Modules

### Module 1: Data Exploration
- Explore customer, account, transaction and branch datasets.
- Understand dataset structure.
- Identify missing and duplicate values.

### Module 2: Data Cleaning
- Remove duplicate records.
- Handle missing values.
- Standardize date and time formats.
- Validate transaction amounts.
- Generate cleaned datasets.

### Module 3: Database Management
- Create the MySQL database.
- Design customer, account, branch and transaction tables.
- Establish primary and foreign key relationships.
- Import cleaned CSV datasets.

### Module 4: Transaction Investigation
- Calculate total transaction counts.
- Analyze transaction amounts.
- Examine payment modes.
- Identify failed transactions.
- Analyze daily and monthly trends.

### Module 5: Suspicious Activity Detection
The project applies predefined rules to identify unusual patterns, including:
- High-value transactions.
- Multiple transactions within a short period.
- High daily transaction frequency.
- Repeated failed transactions.
- Transactions from inactive accounts.

### Module 6: Risk Analysis
Transactions are categorized into:
- Low Risk
- Medium Risk
- High Risk

Risk categories are assigned based on predefined project thresholds and detection rules.

### Module 7: Dashboard Development
Power BI is used to visualize:
- Transaction volume.
- Transaction amounts.
- Payment modes.
- Failed transactions.
- Suspicious activity.
- Risk classification.

## 4. Technologies and Tools

| Technology | Purpose |
|---|---|
| Python | Data processing |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| MySQL | Database management |
| SQL | Transaction investigation |
| Power BI | Dashboard visualization |
| VS Code | Development environment |
| GitHub | Version control |

## 5. Database Tables

The MySQL database contains four main tables:

1. Customers
2. Accounts
3. Branches
4. Transactions

Relationships:
- One customer can have multiple accounts.
- One account can have multiple transactions.
- Branch information is maintained separately.

## 6. Project Workflow

1. Collect raw banking datasets.
2. Explore and clean the data.
3. Validate the cleaned datasets.
4. Create the MySQL database.
5. Import cleaned data into MySQL.
6. Perform transaction investigation.
7. Apply suspicious activity detection rules.
8. Classify transaction risk.
9. Generate reports.
10. Build the Power BI dashboard.

## 7. Expected Deliverables

- Cleaned CSV datasets.
- Python data processing scripts.
- MySQL database and SQL scripts.
- Transaction investigation results.
- Suspicious activity detection results.
- Risk classification reports.
- Power BI dashboard.
- Project documentation.

## 8. Conclusion

The Banking Transaction Intelligence project combines data processing, database management and visualization to analyze banking transactions.

It provides a structured approach to identifying unusual transaction patterns and highlighting activities that may require further investigation.

## 9. Disclaimer

The suspicious activity detection rules are based on predefined project thresholds. Identified transactions are potential alerts and should not be considered confirmed fraudulent activities.