-- ============================================
-- 👔 HR DATABASE
-- A company HR system with employees,
-- departments, salaries, and projects.
-- ============================================

DROP DATABASE IF EXISTS hr;
CREATE DATABASE hr;
USE hr;

CREATE TABLE departments (
    dept_id   INT AUTO_INCREMENT PRIMARY KEY,
    name      VARCHAR(100) NOT NULL,
    location  VARCHAR(100)
);

CREATE TABLE employees (
    emp_id      INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(100) UNIQUE,
    dept_id     INT,
    manager_id  INT,
    hire_date   DATE,
    job_title   VARCHAR(100),
    FOREIGN KEY (dept_id)    REFERENCES departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE salaries (
    salary_id  INT AUTO_INCREMENT PRIMARY KEY,
    emp_id     INT,
    amount     DECIMAL(10,2) NOT NULL,
    from_date  DATE NOT NULL,
    to_date    DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id  INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    dept_id     INT,
    start_date  DATE,
    end_date    DATE,
    budget      DECIMAL(12,2),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE project_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id    INT,
    emp_id        INT,
    role          VARCHAR(100),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (emp_id)     REFERENCES employees(emp_id)
);

-- SEED DATA

INSERT INTO departments (name, location) VALUES
('Engineering',  'Nairobi'),
('Marketing',    'Nairobi'),
('Finance',      'Mombasa'),
('HR',           'Nairobi'),
('Product',      'Nairobi');

-- Managers first (no manager_id)
INSERT INTO employees (first_name, last_name, email, dept_id, manager_id, hire_date, job_title) VALUES
('Rebecca',  'Mwangi',   'rebecca@co.com',  1, NULL, '2018-03-01', 'Engineering Manager'),
('Samuel',   'Oduya',    'samuel@co.com',   2, NULL, '2019-01-15', 'Marketing Manager'),
('Fatuma',   'Ali',      'fatuma@co.com',   3, NULL, '2017-06-10', 'Finance Manager'),
('George',   'Kariuki',  'george@co.com',   4, NULL, '2020-02-20', 'HR Manager'),
('Nancy',    'Waweru',   'nancy@co.com',    5, NULL, '2019-08-05', 'Product Manager');

-- Staff
INSERT INTO employees (first_name, last_name, email, dept_id, manager_id, hire_date, job_title) VALUES
('Kevin',    'Omondi',   'kevin@co.com',    1, 1, '2020-05-01', 'Software Engineer'),
('Aisha',    'Bashir',   'aisha@co.com',    1, 1, '2021-03-15', 'Software Engineer'),
('Brian',    'Ngugi',    'brian@co.com',    1, 1, '2022-01-10', 'Junior Engineer'),
('Joyce',    'Kamau',    'joyce@co.com',    2, 2, '2021-07-20', 'Marketing Analyst'),
('Peter',    'Rotich',   'peter@co.com',    2, 2, '2022-09-01', 'Content Strategist'),
('Grace',    'Adhiambo', 'grace@co.com',    3, 3, '2020-11-15', 'Accountant'),
('Daniel',   'Mutua',    'daniel@co.com',   3, 3, '2023-02-01', 'Junior Accountant'),
('Mercy',    'Njoroge',  'mercy@co.com',    4, 4, '2021-05-10', 'HR Specialist'),
('James',    'Kiprotich','james@co.com',    5, 5, '2022-04-18', 'Product Analyst'),
('Linda',    'Chebet',   'linda@co.com',    5, 5, '2023-01-09', 'UX Designer');

INSERT INTO salaries (emp_id, amount, from_date, to_date) VALUES
(1,  180000, '2018-03-01', NULL),
(2,  160000, '2019-01-15', NULL),
(3,  170000, '2017-06-10', NULL),
(4,  150000, '2020-02-20', NULL),
(5,  175000, '2019-08-05', NULL),
(6,  120000, '2020-05-01', '2022-04-30'),
(6,  135000, '2022-05-01', NULL),
(7,  125000, '2021-03-15', NULL),
(8,   90000, '2022-01-10', NULL),
(9,  105000, '2021-07-20', NULL),
(10,  95000, '2022-09-01', NULL),
(11, 110000, '2020-11-15', NULL),
(12,  80000, '2023-02-01', NULL),
(13, 100000, '2021-05-10', NULL),
(14, 115000, '2022-04-18', NULL),
(15,  95000, '2023-01-09', NULL);

INSERT INTO projects (name, dept_id, start_date, end_date, budget) VALUES
('Mobile App v2',       1, '2023-06-01', '2024-03-31', 500000),
('Brand Refresh',       2, '2023-09-01', '2024-01-31', 200000),
('ERP Migration',       3, '2023-01-01', '2023-12-31', 750000),
('Talent Pipeline',     4, '2024-01-01', NULL,         100000),
('Product Roadmap 2024',5, '2024-01-15', NULL,         150000);

INSERT INTO project_assignments (project_id, emp_id, role) VALUES
(1, 1,  'Tech Lead'),
(1, 6,  'Backend Developer'),
(1, 7,  'Frontend Developer'),
(1, 8,  'QA Engineer'),
(2, 2,  'Project Lead'),
(2, 9,  'Analyst'),
(2, 10, 'Copywriter'),
(3, 3,  'Finance Lead'),
(3, 11, 'Analyst'),
(4, 4,  'HR Lead'),
(4, 13, 'Recruiter'),
(5, 5,  'Product Lead'),
(5, 14, 'Analyst'),
(5, 15, 'Designer');
