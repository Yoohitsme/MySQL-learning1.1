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
