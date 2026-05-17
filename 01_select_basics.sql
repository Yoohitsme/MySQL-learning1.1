-- ============================================
-- 📚 LIBRARY DATABASE
-- A public library with books, members,
-- loans, and authors.
-- ============================================

DROP DATABASE IF EXISTS library;
CREATE DATABASE library;
USE library;

CREATE TABLE authors (
    author_id  INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    nationality VARCHAR(50)
);

CREATE TABLE books (
    book_id     INT AUTO_INCREMENT PRIMARY KEY,
    title       VARCHAR(150) NOT NULL,
    author_id   INT,
    genre       VARCHAR(50),
    published   YEAR,
    copies      INT DEFAULT 1,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE members (
    member_id  INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) UNIQUE,
    joined     DATE,
    active     BOOLEAN DEFAULT TRUE
);

CREATE TABLE loans (
    loan_id     INT AUTO_INCREMENT PRIMARY KEY,
    book_id     INT,
    member_id   INT,
    loaned_on   DATE NOT NULL,
    due_date    DATE NOT NULL,
    returned_on DATE,
    FOREIGN KEY (book_id)   REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- SEED DATA

INSERT INTO authors (name, nationality) VALUES
('Chinua Achebe',        'Nigerian'),
('Ngũgĩ wa Thiong\'o',   'Kenyan'),
('Gabriel García Márquez','Colombian'),
('Chimamanda Ngozi Adichie','Nigerian'),
('Haruki Murakami',      'Japanese'),
('George Orwell',        'British'),
('Toni Morrison',        'American');

INSERT INTO books (title, author_id, genre, published, copies) VALUES
('Things Fall Apart',              1, 'Literary Fiction', 1958, 3),
('Weep Not, Child',                2, 'Literary Fiction', 1964, 2),
('One Hundred Years of Solitude',  3, 'Magical Realism',  1967, 2),
('Purple Hibiscus',                4, 'Literary Fiction', 2003, 3),
('Half of a Yellow Sun',           4, 'Historical Fiction',2006,2),
('Norwegian Wood',                 5, 'Literary Fiction', 1987, 2),
('Kafka on the Shore',             5, 'Magical Realism',  2002, 1),
('1984',                           6, 'Dystopian',        1949, 4),
('Animal Farm',                    6, 'Satire',           1945, 3),
('Beloved',                        7, 'Literary Fiction', 1987, 2),
('A Grain of Wheat',               2, 'Historical Fiction',1967,2),
('Americanah',                     4, 'Literary Fiction', 2013, 3);

INSERT INTO members (name, email, joined, active) VALUES
('Peter Kamau',    'peter@lib.com',   '2021-03-01', TRUE),
('Amina Hassan',   'amina@lib.com',   '2021-06-15', TRUE),
('John Otieno',    'john@lib.com',    '2022-01-10', TRUE),
('Sarah Njeri',    'sarah@lib.com',   '2022-04-22', TRUE),
('Tom Mwenda',     'tom@lib.com',     '2022-09-05', FALSE),
('Lucy Akinyi',    'lucy@lib.com',    '2023-01-18', TRUE),
('Mark Kipchoge',  'mark@lib.com',    '2023-05-30', TRUE);

INSERT INTO loans (book_id, member_id, loaned_on, due_date, returned_on) VALUES
(1,  1, '2024-01-05', '2024-01-19', '2024-01-18'),
(8,  1, '2024-01-20', '2024-02-03', '2024-02-01'),
(3,  2, '2024-01-08', '2024-01-22', '2024-01-25'),  -- returned late
(4,  3, '2024-01-15', '2024-01-29', '2024-01-28'),
(12, 4, '2024-01-22', '2024-02-05', NULL),           -- still out
(6,  5, '2024-01-10', '2024-01-24', '2024-01-23'),
(9,  6, '2024-02-01', '2024-02-15', NULL),           -- still out
(2,  7, '2024-02-05', '2024-02-19', '2024-02-18'),
(5,  2, '2024-02-10', '2024-02-24', NULL),           -- still out
(10, 3, '2024-02-12', '2024-02-26', '2024-02-25'),
(11, 1, '2024-02-15', '2024-02-29', NULL),           -- overdue
(7,  4, '2024-01-30', '2024-02-13', '2024-02-13');
