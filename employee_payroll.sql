create database employee_payroll;
use employee_payroll;

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    hire_date DATE,
    department VARCHAR(50),
    position VARCHAR(50)
);

CREATE TABLE salary (
    salary_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    basic DECIMAL(10,2) NOT NULL,
    allowance DECIMAL(10,2) DEFAULT 0.00,
    deductions DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);

CREATE TABLE payslips (
    payslip_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    pay_date DATE NOT NULL,
    total_salary DECIMAL(10,2),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);


INSERT INTO employees (first_name, last_name, email, phone, hire_date, department, position)
VALUES 
('ashok', 'kumar', 'ashok.avl@example.com', '9876543219', '2022-01-15', 'Finance', 'Accountant'),
('hari', 'krish', 'hari.kr@example.com', '9500587644', '2023-03-10', 'IT', 'Software Engineer'),
('naga', 'surya', 'naga.sur@example.com', '9786435326', '2021-08-01', 'HR', 'HR Manager');


INSERT INTO salary (emp_id, basic, allowance, deductions)
VALUES 
(1, 71000, 5000, 2000),
(2, 70000, 8000, 3000),
(3, 72000, 6000, 2500);


INSERT INTO payslips (emp_id, pay_date, total_salary)
SELECT 
    s.emp_id,
    CURDATE() AS pay_date,
    (s.basic + s.allowance - s.deductions) AS total_salary
FROM salary s;

-- ----------------------------------------
-- View All Employee Payroll Info
-- ----------------------------------------
SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.department,
    e.position,
    s.basic,
    s.allowance,
    s.deductions,
    (s.basic + s.allowance - s.deductions) AS net_salary
FROM employees e
JOIN salary s ON e.emp_id = s.emp_id;

-- ----------------------------------------
-- View Payslip History
-- ----------------------------------------
SELECT 
    p.payslip_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    p.pay_date,
    p.total_salary
FROM payslips p
JOIN employees e ON p.emp_id = e.emp_id;

SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.department,
    e.position,
    s.basic,
    s.allowance,
    s.deductions,
    (s.basic + s.allowance - s.deductions) AS net_salary
FROM employees e
JOIN salary s ON e.emp_id = s.emp_id;

INSERT INTO employees (first_name, last_name, email, phone, hire_date, department, position)
VALUES 
('Arun', 'Kumar', 'arun.kumar@tamilnadu.com', '9876543210', '2023-07-01', 'Operations', 'Supervisor'),
('Pr', 'Sundar', 'priya.sundar@tamilnadu.com', '9090909090', '2022-12-15', 'HR', 'Recruiter'),
('Karthik', 'Raja', 'karthik.raja@tamilnadu.com', '9123456789', '2024-03-20', 'IT', 'Support Engineer');


SELECT * FROM employees ORDER BY emp_id DESC;
select * from employees;

SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.email,
    e.phone,
    e.hire_date,
    e.department,
    e.position,
    s.basic,
    s.allowance,
    s.deductions,
    (s.basic + s.allowance - s.deductions) AS net_salary
FROM employees e
JOIN salary s ON e.emp_id = s.emp_id
ORDER BY e.emp_id;

INSERT INTO salary (emp_id, basic, allowance, deductions)
VALUES 
(4, 61000, 5000, 2000),
(5, 60000, 8000, 3000),
(6, 74000, 6000, 2500);


SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.email,
    e.phone,
    e.department,
    e.position,
    s.basic,
    s.allowance,
    s.deductions,
    (s.basic + s.allowance - s.deductions) AS net_salary,
    p.pay_date,
    p.total_salary
FROM employees e
JOIN salary s ON e.emp_id = s.emp_id
LEFT JOIN payslips p ON e.emp_id = p.emp_id
ORDER BY e.emp_id, p.pay_date DESC;

-- Replace emp_id values as needed
INSERT INTO payslips (emp_id, pay_date, total_salary)
SELECT 
    s.emp_id,
    CURDATE(),
    (s.basic + s.allowance - s.deductions) AS total_salary
FROM salary s
WHERE s.emp_id IN (4, 5, 6);  -- Example emp_ids of new employees








