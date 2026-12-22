# Banking Transaction Data Quality Report

| Dataset      |   Original Records |   Cleaned Records |   Rejected Records |
|:-------------|-------------------:|------------------:|-------------------:|
| Customers    |                206 |               200 |                  6 |
| Branches     |                 10 |                10 |                  0 |
| Accounts     |                264 |               257 |                  7 |
| Transactions |               6182 |              5970 |                212 |

Cleaning rules:
- Removed duplicate primary-key records after retaining first occurrence.
- Standardised dates and categorical text.
- Rejected missing and unmatched account references.
- Rejected invalid transaction amounts and unsupported categories.
- Preserved rejected transactions for audit.
