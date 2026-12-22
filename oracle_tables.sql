-- Law Firm Database (Oracle)
-- Creates the 7 tables

CREATE TABLE clients (
    client_id   NUMBER PRIMARY KEY,
    full_name   VARCHAR2(100) NOT NULL,
    client_type VARCHAR2(30) NOT NULL CHECK (client_type IN ('Individual', 'Company')),
    city        VARCHAR2(30) NOT NULL
);

CREATE TABLE cases (
    case_id     NUMBER PRIMARY KEY,
    client_id   NUMBER NOT NULL REFERENCES clients(client_id),
    case_type   VARCHAR2(30) NOT NULL CHECK (case_type IN ('Social Service', 'Personal', 'Corporate')),
    opened_date DATE NOT NULL,
    closed_date DATE,              -- empty while the case is open
    fee_sar     NUMBER(12,2) NOT NULL
);

CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    full_name   VARCHAR2(100) NOT NULL,
    job_type    VARCHAR2(30) NOT NULL CHECK (job_type IN ('President', 'Lawyer', 'Receptionist', 'Finance')),
    hire_date   DATE NOT NULL
);

CREATE TABLE lawyers (
    employee_id     NUMBER PRIMARY KEY REFERENCES employees(employee_id),
    degree          VARCHAR2(30) NOT NULL CHECK (degree IN ('Bachelor', 'Master', 'Doctorate')),
    receptionist_id NUMBER REFERENCES employees(employee_id)   -- bachelor lawyers only
);

CREATE TABLE case_assignments (
    case_id     NUMBER NOT NULL REFERENCES cases(case_id),
    employee_id NUMBER NOT NULL REFERENCES employees(employee_id),
    PRIMARY KEY (case_id, employee_id)
);

CREATE TABLE arbitrations (
    arbitration_id NUMBER PRIMARY KEY,
    case_id        NUMBER NOT NULL UNIQUE REFERENCES cases(case_id),
    start_date     DATE NOT NULL,
    end_date       DATE             -- empty while the arbitration is running
);

CREATE TABLE payments (
    payment_id   NUMBER PRIMARY KEY,
    case_id      NUMBER NOT NULL REFERENCES cases(case_id),
    payment_date DATE NOT NULL,
    amount_sar   NUMBER(12,2) NOT NULL
);
