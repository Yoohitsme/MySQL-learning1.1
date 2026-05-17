-- ============================================
-- 03 · JOINS
-- Database: ecommerce / library / hr
-- ============================================
USE ecommerce;

-- INNER JOIN — only matching rows on both sides
-- Products with their category names
SELECT p.name, p.price, c.name AS category
FROM products p
INNER JOIN categories c ON p.category_id = c.category_id;

-- Orders with customer names
SELECT o.order_id, o.order_date, o.status,
       c.first_name, c.last_name
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- Full order detail (3-table join)
SELECT
    o.order_id,
    c.first_name,
    p.name        AS product,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total
FROM orders o
JOIN customers   c  ON o.customer_id  = c.customer_id
JOIN order_items oi ON o.order_id     = oi.order_id
JOIN products    p  ON oi.product_id  = p.product_id
ORDER BY o.order_id;

-- LEFT JOIN — keep all rows from the LEFT table
-- All customers, even those with no orders
SELECT c.first_name, c.last_name, o.order_id, o.status
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_id;

-- Find customers who have NEVER placed an order
SELECT c.first_name, c.last_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Products that have never been reviewed
SELECT p.name
FROM products p
LEFT JOIN reviews r ON p.product_id = r.product_id
WHERE r.review_id IS NULL;

-- SELF JOIN — employees reporting to a manager (hr db)
USE hr;
SELECT
    e.first_name  AS employee,
    e.job_title,
    m.first_name  AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id
ORDER BY m.first_name, e.first_name;

-- Books and their authors (library db)
USE library;
SELECT b.title, a.name AS author, a.nationality, b.genre
FROM books b
JOIN authors a ON b.author_id = a.author_id
ORDER BY a.name;

-- ✏️  EXERCISES
-- A. (ecommerce) List every order item showing: order date, customer name,
--    product name, quantity, and line total.
-- B. (library) Which members currently have books checked out? Show member
--    name, book title, and due date.
-- C. (hr) Show every employee with their department name and manager's name.
-- D. (ecommerce) Find products that have at least one review, showing the
--    product name and the reviewer's first name.
