# Task 3 (task 34): E-Commerce Dataset SQL Analysis

**Objective:** Analyze global ecommerce orders, AOV, category rankings, churn, and CLV using SQLite.

**Tools:** SQLite 3.49.1, Python (free/open-source).

**Dataset:** `ecommerce.db` mirrors `ecommerce-dataset-analysis-with-sql.ipynb` with 3 relational tables: `customers` (60 rows, 4 `NULL` countries), `products` (16 rows, 2 unsold), and `orders` (180 rows, 2022–2025, 3 `NULL` prices, 4 `NULL` ratings).

**Files:** `ecommerce.db`, `task3_queries.sql`, `answers.md`, `screenshots/` (10 PNGs), `task34_ecommerce_analysis.xlsx`, `task3_submission.pdf`.

**How to Run:**
```bash
sqlite3 ecommerce.db < task3_queries.sql
```

**Key Findings:**
1. **Top products:** `Samsung Galaxy S23` (\$33,622.60), `iPhone 14` (\$20,129.85), and `Dyson Vacuum` (\$12,450.05).
2. **AOV & retention:** \$535.39 overall AOV; **88.68%** repeat customers vs. 11.32% one-time.
3. **Churn (2022→2023):** **14.29%** (3 of 21 cohort customers churned).
