# 🏦 Banking Transaction Intelligence
### Intelligent Banking Transaction Analysis & Suspicious Activity Detection System

<p align="center">

**A Data Analytics Project using Python, MySQL, SQL & Power BI**

</p>

---

## 📌 Project Overview

Banking Transaction Intelligence is a data-driven analytics project designed to analyze banking transactions, identify unusual transaction patterns, detect potentially suspicious activities, and classify transaction risk levels.

The project combines Python-based data preprocessing, MySQL database management, SQL-driven investigation, and Power BI visualization to transform raw banking data into meaningful insights.

The primary goal is to support better transaction monitoring and provide insights that can assist in identifying potentially risky banking activities.

## 🎯 Project Objectives

- Analyze large volumes of banking transaction data.
- Clean and preprocess raw datasets using Python.
- Store and manage structured banking data using MySQL.
- Perform transaction investigation using SQL queries.
- Identify potentially suspicious transaction patterns.
- Classify transactions based on defined risk levels.
- Visualize transaction insights through an interactive Power BI dashboard.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data exploration and preprocessing |
| Pandas | Data manipulation and cleaning |
| NumPy | Numerical operations |
| MySQL | Relational database management |
| SQL | Transaction investigation and detection |
| Power BI | Interactive dashboard and visualization |
| Visual Studio Code | Development environment |
| Git & GitHub | Version control and project collaboration |

## 📂 Project Structure

```text
Banking_Transaction_Intelligence/
│
├── data/
│   ├── raw/
│   ├── cleaned/
│   └── rejected/
│
├── python/
│   ├── 01_explore_data.py
│   ├── 02_data_cleaning.py
│   └── 03_verify_data.py
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_load_data.sql
│   ├── 04_data_validation.sql
│   ├── 05_transaction_investigation.sql
│   ├── 06_suspicious_activity_rules.sql
│   └── 07_risk_analysis.sql
│
├── reports/
├── docs/
├── screenshots/
├── dashboard/
├── architecture/
├── tests/
│
├── requirements.txt
└── README.md
```

## 📊 Datasets

The project uses four banking datasets:

1. **Customer Master** – Customer information and registration details.
2. **Account Master** – Banking account details and account status.
3. **Transaction Logs** – Banking transaction records and payment information.
4. **Branch Master** – Banking branch information.

## ⚙️ Project Workflow

```text
Raw Banking Datasets
        ↓
Data Exploration
        ↓
Data Cleaning & Preprocessing
        ↓
MySQL Database Storage
        ↓
SQL Transaction Investigation
        ↓
Suspicious Activity Detection
        ↓
Risk Classification
        ↓
Power BI Dashboard
        ↓
Actionable Banking Insights
```

## 🔍 Suspicious Activity Detection

The project applies rule-based SQL analysis to identify potentially unusual activities, including:

- High-value transactions.
- Unusually frequent daily transactions.
- Multiple transactions within a short time interval.
- Transactions associated with inactive or blocked accounts.
- Repeated failed transactions.
- Transactions significantly above an account's average transaction amount.

## 🚦 Risk Classification

Transactions and account activities are analyzed using defined risk categories.

| Risk Level | Description |
|---|---|
| 🔴 High | High-value transactions, inactive-account activity, or unusually high daily frequency |
| 🟠 Medium | Rapid transactions, repeated failures, or transactions significantly above account average |
| 🟢 Low | Transactions not matching the defined medium- or high-risk rules |

*Risk flags indicate patterns requiring further investigation; they do not establish that fraud has occurred.*

## 📈 Dashboard

The Power BI dashboard is intended to provide visual insights into:

- Total transaction volume.
- Total transaction value.
- Debit and credit analysis.
- Transaction status distribution.
- High-value transaction monitoring.
- Suspicious activity and risk analysis.
- Account-wise and customer-wise transaction trends.

## 📁 Project Documentation

Detailed project information is available in the `docs/` and `reports/` folders, including:

- Project introduction.
- Dataset dictionary.
- Database documentation.
- Detection rules.
- Risk classification logic.
- Data quality reports.

## 👥 Team Contributions

This project is developed collaboratively by a team of four members.

| Member | Responsibility |
|---|---|
| Member 1 | Python data exploration and cleaning |
| Member 2 | MySQL database design and data loading |
| Member 3 | SQL transaction investigation and suspicious activity detection |
| Member 4 | Power BI dashboard and project documentation |

## 🚀 Expected Outcomes

- Improved understanding of banking transaction patterns.
- Structured and cleaned banking datasets.
- Identification of potentially suspicious transactions.
- Meaningful transaction risk classification.
- Interactive visualization of banking insights.
- A reusable analytical workflow for transaction monitoring.

## 💻 Installation & Execution

**1. Clone the repository**

```bash
git clone https://github.com/kaviya625/Banking_Transaction_Intelligence.git
```

**2. Navigate to the project directory**

```bash
cd Banking_Transaction_Intelligence
```

**3. Install Python dependencies**

```bash
pip install -r requirements.txt
```

**4. Execute the Python scripts**

Run the exploration, cleaning, and verification scripts from the `python/` folder.

**5. Set up the MySQL database**

Execute the SQL scripts in the `sql/` folder using MySQL Workbench. Import the cleaned CSV files in the documented order.

**6. Open the Power BI dashboard**

Open the `.pbix` file in the `dashboard/` folder when available.

## 🔮 Future Enhancements

- Machine learning-based fraud detection.
- Real-time transaction monitoring.
- Automated suspicious activity alerts.
- Advanced customer risk profiling.
- Integration with live banking data sources.

Conclusion
Banking Transaction Intelligence demonstrates the effective application of data analytics and database technologies in banking transaction monitoring. By integrating Python-based data preprocessing, MySQL database management, SQL-driven transaction investigation, and Power BI visualization, the project provides a structured approach to analyzing financial transaction patterns and identifying potentially suspicious activities.

The project highlights how raw banking data can be transformed into meaningful insights through systematic data cleaning, transaction analysis, and risk assessment. It also establishes a foundation for further enhancements, including machine learning-based anomaly detection and real-time transaction monitoring.

Overall, this project emphasizes the role of data-driven analytical solutions in strengthening transaction monitoring, supporting informed decision-making, and improving risk awareness in the banking domain



