-- ============================================
-- 🛒 ECOMMERCE DATABASE
-- An online store with customers, products,
-- orders, and reviews.
-- ============================================

DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;

-- TABLES

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(100) UNIQUE NOT NULL,
    country     VARCHAR(50),
    joined_at   DATE
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    product_id   INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    category_id  INT,
    price        DECIMAL(10,2) NOT NULL,
    stock        INT DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id    INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date  DATE NOT NULL,
    status      ENUM('pending','shipped','delivered','cancelled') DEFAULT 'pending',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id    INT AUTO_INCREMENT PRIMARY KEY,
    order_id   INT,
    product_id INT,
    quantity   INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE reviews (
    review_id   INT AUTO_INCREMENT PRIMARY KEY,
    product_id  INT,
    customer_id INT,
    rating      TINYINT CHECK (rating BETWEEN 1 AND 5),
    body        TEXT,
    reviewed_at DATE,
    FOREIGN KEY (product_id)  REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- SEED DATA

INSERT INTO customers (first_name, last_name, email, country, joined_at) VALUES
('Alice',   'Wanjiku',  'alice@email.com',   'Kenya',        '2022-01-15'),
('Brian',   'Omondi',   'brian@email.com',   'Kenya',        '2022-03-22'),
('Clara',   'Santos',   'clara@email.com',   'Brazil',       '2022-05-10'),
('David',   'Kim',      'david@email.com',   'South Korea',  '2022-07-04'),
('Evelyn',  'Müller',   'evelyn@email.com',  'Germany',      '2022-09-18'),
('Frank',   'Dubois',   'frank@email.com',   'France',       '2023-01-02'),
('Grace',   'Achieng',  'grace@email.com',   'Kenya',        '2023-02-14'),
('Hassan',  'Al-Amin',  'hassan@email.com',  'Egypt',        '2023-04-30'),
('Iris',    'Nakamura', 'iris@email.com',    'Japan',        '2023-06-11'),
('James',   'Mwangi',   'james@email.com',   'Kenya',        '2023-08-25');

INSERT INTO categories (name) VALUES
('Electronics'), ('Clothing'), ('Books'), ('Home & Garden'), ('Sports');

INSERT INTO products (name, category_id, price, stock) VALUES
('Wireless Headphones',   1, 79.99,  120),
('Mechanical Keyboard',   1, 129.99,  45),
('USB-C Hub',             1, 39.99,  200),
('Running Shoes',         2, 89.99,   80),
('Linen Shirt',           2, 34.99,  150),
('Denim Jacket',          2, 59.99,   60),
('SQL for Beginners',     3, 24.99,  300),
('The Pragmatic Programmer',3,44.99, 180),
('Garden Hose 20m',       4, 29.99,   90),
('Yoga Mat',              5, 27.99,  110),
('Dumbbells Set 10kg',    5, 54.99,   55),
('Bluetooth Speaker',     1, 49.99,  175);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2023-09-01', 'delivered'),
(1, '2023-11-20', 'delivered'),
(2, '2023-09-15', 'delivered'),
(3, '2023-10-02', 'shipped'),
(4, '2023-10-18', 'delivered'),
(5, '2023-11-05', 'delivered'),
(6, '2023-11-22', 'pending'),
(7, '2023-12-01', 'shipped'),
(8, '2023-12-10', 'delivered'),
(9, '2024-01-05', 'delivered'),
(10,'2024-01-15', 'pending'),
(2, '2024-01-20', 'cancelled');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1,  1, 79.99),
(1,  7,  2, 24.99),
(2,  2,  1,129.99),
(3,  4,  1, 89.99),
(3,  10, 1, 27.99),
(4,  5,  2, 34.99),
(5,  8,  1, 44.99),
(5,  3,  1, 39.99),
(6,  11, 1, 54.99),
(6,  6,  1, 59.99),
(7,  12, 2, 49.99),
(8,  1,  1, 79.99),
(8,  9,  1, 29.99),
(9,  7,  1, 24.99),
(10, 4,  2, 89.99),
(11, 2,  1,129.99),
(12, 10, 1, 27.99);

INSERT INTO reviews (product_id, customer_id, rating, body, reviewed_at) VALUES
(1, 1, 5, 'Amazing sound quality, very comfortable.',      '2023-09-10'),
(7, 1, 4, 'Great intro book, clear examples.',             '2023-09-12'),
(4, 2, 5, 'Best running shoes I have owned.',              '2023-09-20'),
(8, 4, 5, 'A classic. Changed how I write code.',          '2023-10-25'),
(1, 8, 4, 'Good headphones, battery could be better.',     '2023-12-15'),
(12,7, 3, 'Decent speaker but not the loudest.',           '2023-12-08'),
(11,5, 5, 'Solid dumbbells, great value.',                 '2023-11-12'),
(7, 9, 4, 'Good for beginners, a bit basic for me.',       '2024-01-10');
