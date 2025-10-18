

-- =====================================
-- 1️⃣ CUSTOMER TABLE
-- =====================================
CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,  -- hashed password
    aadhar_number VARCHAR(12) UNIQUE NOT NULL,
    permanent_address VARCHAR(255),
    state VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15) UNIQUE NOT NULL,
    status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE',
    dob DATE,
    age INT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    father_name VARCHAR(100),
    mother_name VARCHAR(100)
);

-- =====================================
-- 2️⃣ BRANCH TABLE
-- =====================================
CREATE TABLE branch (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    branch_code VARCHAR(20) UNIQUE NOT NULL,
    bank_name VARCHAR(100) NOT NULL,
    ifsc_code VARCHAR(20) UNIQUE NOT NULL,
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    manager_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- =====================================
-- 3️⃣ ACCOUNTS TABLE
-- =====================================
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    account_type ENUM('SAVINGS', 'CURRENT') NOT NULL,
    bank_name VARCHAR(100),
    branch_name VARCHAR(100),
    balance DECIMAL(15,2) DEFAULT 0.00,
    status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    account_number VARCHAR(20) UNIQUE NOT NULL,
    ifsc_code VARCHAR(20),
    name_on_account VARCHAR(100),
    linked_phone VARCHAR(15),
    saving_amount DECIMAL(15,2) DEFAULT 0.00,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES branch(branch_id) ON DELETE SET NULL
);

-- =====================================
-- 4️⃣ TRANSACTIONS TABLE
-- =====================================
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    utr_number VARCHAR(50) UNIQUE NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    transaction_amount DECIMAL(15,2) NOT NULL,
    debited_date TIMESTAMP NULL,
    account_id INT,
    balance_amount DECIMAL(15,2),
    description VARCHAR(255),
    modified_by VARCHAR(100),
    receiver_name VARCHAR(100),
    transaction_type ENUM('DEPOSIT', 'WITHDRAWAL') NOT NULL,
    mode_of_transaction ENUM('CREDIT', 'DEBIT', 'UPI', 'QR_CODE'),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id) ON DELETE CASCADE
);

-- =====================================
-- 5️⃣ LOAN TABLE
-- =====================================
CREATE TABLE loan (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_id INT,
    customer_id INT,
    loan_type ENUM('PERSONAL', 'HOME', 'CAR', 'EDUCATION', 'BUSINESS') NOT NULL,
    loan_amount DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(5,2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status ENUM('APPROVED', 'PENDING', 'REJECTED', 'CLOSED') DEFAULT 'PENDING',
    emi_amount DECIMAL(15,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (branch_id) REFERENCES branch(branch_id) ON DELETE SET NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE
);

-- =====================================
-- 6️⃣ BORROWER TABLE (Customer taking a loan)
-- =====================================
CREATE TABLE borrower (
    borrower_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    loan_id INT NOT NULL,
    borrowed_on DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (loan_id) REFERENCES loan(loan_id) ON DELETE CASCADE,
    UNIQUE (customer_id, loan_id)
);

-- =====================================
-- 7️⃣ DEPOSITOR TABLE (Customer owning an account)
-- =====================================
CREATE TABLE depositor (
    depositor_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    account_id INT NOT NULL,
    joined_on DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id) ON DELETE CASCADE,
    UNIQUE (customer_id, account_id)
);



-- 1. Insert customers (capturing IDs)
INSERT INTO customer (username, password, aadhar_number, permanent_address, state, country, city, email, phone_number, status, dob, age, gender, father_name, mother_name) VALUES
('user1', 'hashedpass1', '123456789012', '123 Elm St', 'Maharashtra', 'India', 'Mumbai', 'user1@example.com', '9876543210', 'ACTIVE', '1990-05-15', 35, 'MALE', 'Rajesh', 'Sita'),
('user2', 'hashedpass2', '223456789012', '234 Oak St', 'Karnataka', 'India', 'Bangalore', 'user2@example.com', '9876543211', 'ACTIVE', '1985-11-20', 39, 'FEMALE', 'Suresh', 'Gita'),
('user3', 'hashedpass3', '323456789012', '345 Pine St', 'Delhi', 'India', 'New Delhi', 'user3@example.com', '9876543212', 'INACTIVE', '1995-03-10', 30, 'OTHER', 'Vijay', 'Meena'),
('user4', 'hashedpass4', '423456789012', '456 Cedar St', 'Tamil Nadu', 'India', 'Chennai', 'user4@example.com', '9876543213', 'ACTIVE', '1988-07-21', 37, 'MALE', 'Arun', 'Lakshmi'),
('user5', 'hashedpass5', '523456789012', '567 Birch St', 'Uttar Pradesh', 'India', 'Lucknow', 'user5@example.com', '9876543214', 'ACTIVE', '1975-02-14', 48, 'FEMALE', 'Ravi', 'Radha'),
('user6', 'hashedpass6', '623456789012', '678 Maple St', 'West Bengal', 'India', 'Kolkata', 'user6@example.com', '9876543215', 'INACTIVE', '1992-12-30', 31, 'OTHER', 'Sanjay', 'Anita');

-- 2. Insert branches (capturing IDs)
INSERT INTO branch (branch_name, branch_code, bank_name, ifsc_code, address, city, state, country, phone_number, email, manager_name) VALUES
('Mumbai Central', 'MUMC01', 'MyBank', 'IFSC0001', '1st Floor, Mumbai Central', 'Mumbai', 'Maharashtra', 'India', '0221234567', 'mumc@mybank.com', 'Amit Sharma'),
('Bangalore MG Road', 'BLRMG01', 'MyBank', 'IFSC0002', '5th Floor, MG Road', 'Bangalore', 'Karnataka', 'India', '0809876543', 'blrmg@mybank.com', 'Nisha Gupta'),
('Chennai Main', 'CHNM01', 'MyBank', 'IFSC0003', '10, Anna Salai, Chennai', 'Chennai', 'Tamil Nadu', 'India', '0441234567', 'chnm@mybank.com', 'Suresh Kumar'),
('Lucknow West', 'LKW01', 'MyBank', 'IFSC0004', '15, Hazratganj, Lucknow', 'Lucknow', 'Uttar Pradesh', 'India', '0522123456', 'lkw@mybank.com', 'Ramesh Singh'),
('Kolkata North', 'KOLN01', 'MyBank', 'IFSC0005', '20, Park Street, Kolkata', 'Kolkata', 'West Bengal', 'India', '0331234567', 'koln@mybank.com', 'Anita Das'),
('Indore Central', 'INDC01', 'MyBank', 'IFSC0006', '50, MG Road, Indore', 'Indore', 'Madhya Pradesh', 'India', '0731123456', 'indc@mybank.com', 'Rajiv Malhotra');

-- 3. Insert accounts (make sure customer_id and branch_id reference above)
INSERT INTO accounts (customer_id, branch_id, account_type, bank_name, branch_name, balance, status, account_number, ifsc_code, name_on_account, linked_phone, saving_amount) VALUES
(1, 1, 'SAVINGS', 'MyBank', 'Mumbai Central', 50000.00, 'ACTIVE', 'ACC10001', 'IFSC0001', 'user1', '9876543210', 50000.00),
(2, 2, 'CURRENT', 'MyBank', 'Bangalore MG Road', 150000.00, 'ACTIVE', 'ACC20001', 'IFSC0002', 'user2', '9876543211', 150000.00),
(3, 3, 'SAVINGS', 'MyBank', 'Chennai Main', 70000.00, 'ACTIVE', 'ACC30001', 'IFSC0003', 'user3', '9876543212', 70000.00),
(4, 4, 'CURRENT', 'MyBank', 'Lucknow West', 80000.00, 'ACTIVE', 'ACC40001', 'IFSC0004', 'user4', '9876543213', 80000.00),
(5, 5, 'SAVINGS', 'MyBank', 'Kolkata North', 90000.00, 'ACTIVE', 'ACC50001', 'IFSC0005', 'user5', '9876543214', 90000.00),
(6, 6, 'CURRENT', 'MyBank', 'Indore Central', 60000.00, 'ACTIVE', 'ACC60001', 'IFSC0006', 'user6', '9876543215', 60000.00);

-- 4. Insert loans (using customer_id and branch_id)
INSERT INTO loan (branch_id, customer_id, loan_type, loan_amount, interest_rate, start_date, end_date, status, emi_amount) VALUES
(1, 1, 'HOME', 1000000.00, 7.5, '2023-01-01', '2033-01-01', 'APPROVED', 10000.00),
(2, 2, 'CAR', 500000.00, 8.0, '2024-06-15', '2030-06-15', 'PENDING', 8000.00),
(3, 3, 'PERSONAL', 300000.00, 9.5, '2024-01-01', '2027-01-01', 'APPROVED', 15000.00),
(4, 4, 'BUSINESS', 800000.00, 10.0, '2023-12-01', '2028-12-01', 'REJECTED', 13000.00),
(5, 5, 'EDUCATION', 400000.00, 6.5, '2025-05-15', '2030-05-15', 'APPROVED', 9000.00),
(6, 6, 'PERSONAL', 250000.00, 9.0, '2024-09-01', '2027-09-01', 'CLOSED', 10000.00);

-- 5. Insert borrower (use customer_id and loan_id)
INSERT INTO borrower (customer_id, loan_id, borrowed_on) VALUES
(1, 1, '2023-01-01'),
(2, 2, '2024-06-15'),
(3, 3, '2024-01-01'),
(4, 4, '2023-12-01'),
(5, 5, '2025-05-15'),
(6, 6, '2024-09-01');

-- 6. Insert depositor (use customer_id and account_id)
INSERT INTO depositor (customer_id, account_id, joined_on) VALUES
(1, 1, '2020-01-01'),
(2, 2, '2021-05-05'),
(3, 3, '2022-07-10'),
(4, 4, '2019-11-20'),
(5, 5, '2023-03-15'),
(6, 6, '2024-06-25');

-- 7. Insert transactions (use account_id)
INSERT INTO transactions (utr_number, transaction_date, transaction_amount, debited_date, account_id, balance_amount, description, modified_by, receiver_name, transaction_type, mode_of_transaction) VALUES
('UTR001', '2025-10-10 10:00:00', 10000.00, '2025-10-10 10:00:00', 1, 60000.00, 'Deposit', 'admin', 'user1', 'DEPOSIT', 'CREDIT'),
('UTR002', '2025-10-11 11:00:00', 20000.00, '2025-10-11 11:00:00', 2, 130000.00, 'Withdrawal', 'admin', 'user2', 'WITHDRAWAL', 'DEBIT'),
('UTR003', '2025-10-12 09:00:00', 5000.00, '2025-10-12 09:00:00', 3, 75000.00, 'Deposit', 'admin', 'user3', 'DEPOSIT', 'CREDIT'),
('UTR004', '2025-10-13 14:30:00', 7000.00, '2025-10-13 14:30:00', 4, 73000.00, 'Withdrawal', 'admin', 'user4', 'WITHDRAWAL', 'DEBIT'),
('UTR005', '2025-10-14 16:45:00', 3000.00, '2025-10-14 16:45:00', 5, 87000.00, 'Deposit', 'admin', 'user5', 'DEPOSIT', 'CREDIT'),
('UTR006', '2025-10-15 13:15:00', 4000.00, '2025-10-15 13:15:00', 6, 65000.00, 'Deposit', 'admin', 'user6', 'DEPOSIT', 'CREDIT');

select * from customer;