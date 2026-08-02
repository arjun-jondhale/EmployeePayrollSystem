-- Employee Payroll Management System - Database Initializer Schema
CREATE DATABASE IF NOT EXISTS payroll_db;
USE payroll_db;

-- 1. Departments Table
CREATE TABLE IF NOT EXISTS departments (
    dept_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    manager VARCHAR(100) NOT NULL
);

-- 2. Employees Table
CREATE TABLE IF NOT EXISTS employees (
    emp_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    gender VARCHAR(20) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address TEXT NOT NULL,
    department VARCHAR(100) NOT NULL,
    designation VARCHAR(100) NOT NULL,
    joining_date DATE NOT NULL,
    basic_salary DOUBLE NOT NULL,
    bank_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(100) NOT NULL,
    ifsc_code VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    photo MEDIUMTEXT,
    profile_photo VARCHAR(255)
);

-- 3. Users Authentication Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    emp_id VARCHAR(50),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);

-- 4. Payroll Records Table
CREATE TABLE IF NOT EXISTS payroll_records (
    pay_id VARCHAR(50) PRIMARY KEY,
    emp_id VARCHAR(50) NOT NULL,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(100) NOT NULL,
    month VARCHAR(20) NOT NULL,
    year VARCHAR(10) NOT NULL,
    basic DOUBLE NOT NULL,
    hra DOUBLE NOT NULL,
    da DOUBLE NOT NULL,
    bonus DOUBLE DEFAULT 0,
    overtime DOUBLE DEFAULT 0,
    pf DOUBLE NOT NULL,
    prof_tax DOUBLE NOT NULL,
    income_tax DOUBLE NOT NULL,
    other_deductions DOUBLE DEFAULT 0,
    gross DOUBLE NOT NULL,
    deductions DOUBLE NOT NULL,
    net DOUBLE NOT NULL,
    status VARCHAR(20) DEFAULT 'Paid',
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id) ON DELETE CASCADE
);

-- 5. System Settings Table
CREATE TABLE IF NOT EXISTS settings (
    id INT PRIMARY KEY,
    hra_percent DOUBLE NOT NULL,
    da_percent DOUBLE NOT NULL,
    pf_percent DOUBLE NOT NULL,
    company_name VARCHAR(150) NOT NULL,
    company_address TEXT NOT NULL
);

-- ==========================================
-- SEED INITIAL DATA
-- ==========================================

-- Seed Departments
INSERT INTO departments (dept_id, name, code, manager) VALUES
('D01', 'IT & Engineering', 'ITENG', 'Alice Smith'),
('D02', 'Human Resources', 'HRMGT', 'Bob Johnson'),
('D03', 'Finance & Accounts', 'FINAC', 'Charlie Brown')
ON DUPLICATE KEY UPDATE name=VALUES(name);

-- Seed Employees
INSERT INTO employees (emp_id, name, gender, dob, email, phone, address, department, designation, joining_date, basic_salary, bank_name, account_number, ifsc_code, status, photo) VALUES
('EMP101', 'John Doe', 'Male', '1990-05-15', 'johndoe@company.com', '9876543210', '123 Tech Park, Silicon Valley, CA', 'IT & Engineering', 'Senior Software Engineer', '2021-06-01', 50000.0, 'State Bank of India', '1234567890', 'SBIN0001234', 'Active', ''),
('EMP102', 'Jane Miller', 'Female', '1988-11-20', 'janemiller@company.com', '9876543211', '456 HR Blvd, New York, NY', 'Human Resources', 'HR Manager', '2020-01-15', 65000.0, 'HDFC Bank', '9876543210', 'HDFC0000123', 'Active', ''),
('EMP103', 'Robert Davis', 'Male', '1985-03-10', 'robertdavis@company.com', '9876543212', '789 Wealth Rd, Chicago, IL', 'Finance & Accounts', 'Finance Director', '2019-10-01', 80000.0, 'ICICI Bank', '1122334455', 'ICIC0000555', 'Active', '')
ON DUPLICATE KEY UPDATE name=VALUES(name);

-- Seed Users Login Credentials
-- Admin Login: admin / admin123
-- Employee Login: EMP101 / emp123 (mapped via Java auth using roles)
INSERT INTO users (username, password, role, emp_id) VALUES
('admin', 'admin123', 'admin', NULL),
('EMP101', 'emp123', 'employee', 'EMP101'),
('EMP102', 'emp123', 'employee', 'EMP102'),
('EMP103', 'emp123', 'employee', 'EMP103')
ON DUPLICATE KEY UPDATE password=VALUES(password);

-- Seed Payroll Slips
INSERT INTO payroll_records (pay_id, emp_id, employee_name, department, month, year, basic, hra, da, bonus, overtime, pf, prof_tax, income_tax, other_deductions, gross, deductions, net, status, generated_at) VALUES
('PAY-001', 'EMP101', 'John Doe', 'IT & Engineering', 'June', '2026', 50000.0, 5000.0, 2500.0, 3000.0, 1500.0, 6000.0, 200.0, 4500.0, 500.0, 62000.0, 11200.0, 50800.0, 'Paid', NOW()),
('PAY-002', 'EMP102', 'Jane Miller', 'Human Resources', 'June', '2026', 65000.0, 6500.0, 3250.0, 0.0, 0.0, 7800.0, 200.0, 6800.0, 0.0, 74750.0, 14800.0, 59950.0, 'Paid', NOW()),
('PAY-003', 'EMP103', 'Robert Davis', 'Finance & Accounts', 'June', '2026', 80000.0, 8000.0, 4000.0, 5000.0, 0.0, 9600.0, 200.0, 9500.0, 1000.0, 97000.0, 20300.0, 76700.0, 'Paid', NOW())
ON DUPLICATE KEY UPDATE status=VALUES(status);

-- Seed Default Settings
INSERT INTO settings (id, hra_percent, da_percent, pf_percent, company_name, company_address) VALUES
(1, 10.0, 5.0, 12.0, 'Vortex Payroll Solutions Pvt Ltd', 'Building 4B, Cyber City, Phase 3, Gurugram, India')
ON DUPLICATE KEY UPDATE company_name=VALUES(company_name);
