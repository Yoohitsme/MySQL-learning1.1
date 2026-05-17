# 🐬 MySQL Learning Lab

A hands-on MySQL learning repo with real sample databases and progressively challenging queries.

## 📁 Structure

```
mysql-learning/
├── databases/          # Sample database schemas + seed data
│   ├── ecommerce.sql   # Online store (orders, products, customers)
│   ├── library.sql     # Book library (books, members, loans)
│   └── hr.sql          # HR system (employees, departments, salaries)
├── queries/            # Practice queries by topic
│   ├── 01_select_basics.sql
│   ├── 02_filtering_and_sorting.sql
│   ├── 03_joins.sql
│   ├── 04_aggregations.sql
│   ├── 05_subqueries.sql
│   └── 06_window_functions.sql
└── notes/              # Quick reference cheat sheets
    └── cheatsheet.md
```

## 🚀 Getting Started

### 1. Start MySQL
```bash
mysql -u root -p
```

### 2. Load a sample database
```bash
mysql -u root -p < databases/ecommerce.sql
mysql -u root -p < databases/library.sql
mysql -u root -p < databases/hr.sql
```

### 3. Connect and start querying
```sql
USE ecommerce;
SHOW TABLES;
```

## 🎯 Suggested Learning Path

| Step | File | Concepts |
|------|------|----------|
| 1 | `queries/01_select_basics.sql` | SELECT, FROM, LIMIT |
| 2 | `queries/02_filtering_and_sorting.sql` | WHERE, ORDER BY, LIKE, IN |
| 3 | `queries/03_joins.sql` | INNER, LEFT, RIGHT JOIN |
| 4 | `queries/04_aggregations.sql` | GROUP BY, COUNT, SUM, AVG |
| 5 | `queries/05_subqueries.sql` | Subqueries, EXISTS, IN |
| 6 | `queries/06_window_functions.sql` | ROW_NUMBER, RANK, LAG, LEAD |




# MySQL Cheat Sheet

## Query Structure (execution order)
```sql
SELECT   columns          -- 5. pick columns
FROM     table            -- 1. source table
JOIN     other ON ...     -- 2. combine tables
WHERE    condition        -- 3. filter rows
GROUP BY column           -- 4. aggregate
HAVING   condition        -- 5. filter groups
ORDER BY column           -- 6. sort
LIMIT    n OFFSET m;      -- 7. paginate
```

## Filtering
| Operator | Example |
|----------|---------|
| `=` `!=` `<` `>` | `price > 50` |
| `BETWEEN` | `price BETWEEN 10 AND 50` |
| `IN` | `country IN ('Kenya','Egypt')` |
| `LIKE` | `name LIKE '%shoe%'` |
| `IS NULL` | `returned_on IS NULL` |
| `AND / OR / NOT` | `x > 1 AND y < 5` |

## Joins
```sql
-- INNER: only matching rows
SELECT * FROM a JOIN b ON a.id = b.a_id;

-- LEFT: all from left, matched from right (NULL if none)
SELECT * FROM a LEFT JOIN b ON a.id = b.a_id;

-- Self-join: table joined to itself
SELECT e.name, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;
```

## Aggregation
```sql
COUNT(*) / COUNT(col)   -- rows / non-null values
SUM(col)
AVG(col)
MIN(col) / MAX(col)
GROUP_CONCAT(col)       -- concatenate values
```

## String Functions
```sql
CONCAT(a, ' ', b)
UPPER(s) / LOWER(s)
LENGTH(s)
SUBSTRING(s, 1, 3)
TRIM(s)
REPLACE(s, 'old', 'new')
```

## Date Functions
```sql
NOW()                         -- current datetime
CURDATE()                     -- current date
DATE_FORMAT(d, '%Y-%m-%d')
YEAR(d) / MONTH(d) / DAY(d)
DATEDIFF(d1, d2)              -- days between
DATE_ADD(d, INTERVAL 7 DAY)
```

## Window Functions
```sql
ROW_NUMBER() OVER (PARTITION BY col ORDER BY col)
RANK()       OVER (...)
DENSE_RANK() OVER (...)
LAG(col, 1)  OVER (ORDER BY col)   -- previous row
LEAD(col, 1) OVER (ORDER BY col)   -- next row
SUM(col)     OVER (PARTITION BY col ORDER BY col)
NTILE(4)     OVER (ORDER BY col)   -- quartiles
PERCENT_RANK() OVER (...)
```

## Useful Patterns

```sql
-- Top N per group
SELECT * FROM (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY group_col ORDER BY sort_col DESC) AS rn
  FROM table
) t WHERE rn <= 3;

-- Running total
SUM(amount) OVER (ORDER BY date ROWS UNBOUNDED PRECEDING)

-- Month-over-month
LAG(val) OVER (ORDER BY month)

-- Find duplicates
SELECT email, COUNT(*)
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

-- Conditional aggregation
SELECT
  COUNT(CASE WHEN status = 'delivered' THEN 1 END) AS delivered,
  COUNT(CASE WHEN status = 'pending'   THEN 1 END) AS pending
FROM orders;
```

## Quick Reference: Sample DBs

| DB | Key Tables |
|----|-----------|
| `ecommerce` | customers, products, categories, orders, order_items, reviews |
| `library` | authors, books, members, loans |
| `hr` | departments, employees, salaries, projects, project_assignments |

