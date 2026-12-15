# Task 3 (task 34): E-Commerce Dataset SQL Analysis — Interview Questions & Answers

---

## 1. What is the difference between `WHERE` and `HAVING`?

- **`WHERE`** filters **individual rows before** `GROUP BY` and aggregation; it cannot use `SUM()`, `COUNT()`, or `AVG()`.
- **`HAVING`** filters **grouped results after** `GROUP BY` has been applied (e.g., `HAVING COUNT(order_id) >= 10`).

---

## 2. What are the different types of joins?

- **`INNER JOIN`**: Only rows matching in **both** tables (e.g., `orders JOIN products`).
- **`LEFT JOIN`**: All left rows + matched right rows (`NULL` if unmatched) — used to find zero-order customers and 2022→2023 churn.
- **`RIGHT JOIN`**: All right rows + matched left rows (native in SQLite 3.39+) — used to identify unsold products.
- **`FULL OUTER JOIN`**: All rows from both tables.
- **`CROSS JOIN`**: Cartesian product.
- **`SELF JOIN`**: Joins a table to itself.

---

## 3. How do you calculate Average Revenue Per User (ARPU) in SQL?

Aggregate total spend per `customer_id` in a derived table, then take `AVG(total_spent)`:

```sql
SELECT
    COALESCE(country, 'Unknown') AS country,
    COUNT(customer_id) AS unique_customers,
    ROUND(AVG(total_spent), 2) AS avg_clv_arpu,
    ROUND(SUM(total_spent), 2) AS country_revenue
FROM (
    SELECT o.customer_id, o.country, SUM(o.quantity * COALESCE(o.unit_price, p.price)) AS total_spent
    FROM orders o
    INNER JOIN products p ON o.product_id = p.product_id
    GROUP BY o.customer_id, o.country
)
GROUP BY COALESCE(country, 'Unknown')
ORDER BY avg_clv_arpu DESC;
```

---

## 4. What are subqueries?

Nested `SELECT` queries placed inside `SELECT`, `FROM`, `WHERE`, or `HAVING`:
- **Scalar subquery**: Returns one value (e.g., overall AOV numerator).
- **Multi-row subquery**: Returns multiple rows for `IN` / `EXISTS`.
- **Derived table**: Temporary result set in `FROM` (used in `Q08a` repeat customer % and `Q08b` CLV/ARPU).
- **Correlated subquery**: References outer-query columns per row.

---

## 5. How do you optimize a SQL query?

1. **Create composite indexes** on filtered/sorted columns (e.g., `idx_orders_country_date(country, order_date)`).
2. **Verify with `EXPLAIN QUERY PLAN`** to replace `SCAN` + `USE TEMP B-TREE FOR ORDER BY` with index `SEARCH`.
3. **Select only needed columns** instead of `SELECT *`.
4. **Filter early** and avoid wrapping indexed columns in functions.
5. **Prefer `JOIN` or `EXISTS`** over slow correlated subqueries.

---

## 6. What is a view in SQL?

A saved virtual table defined by a `SELECT` query (e.g., `v_ecommerce_analytics`). It runs dynamically without duplicating storage, improving reusability, readability, security, and maintainability.

---

## 7. How would you handle NULL values in SQL?

- **Filter with `IS NULL` / `IS NOT NULL`** (never `= NULL`).
- **Replace defaults with `COALESCE()`**: e.g., `COALESCE(country, 'Unknown')` and `COALESCE(o.unit_price, p.price)`.
- **Remember aggregate behavior**: `COUNT(*)` includes `NULL`s; `COUNT(col)`, `SUM(col)`, and `AVG(col)` ignore them.
- **Add `NOT NULL` constraints** at the schema level where missing values shouldn't occur.
