DROP DATABASE IF EXISTS salon;

CREATE DATABASE IF NOT EXISTS salon CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE salon;

CREATE SEQUENCE dep_seq START WITH 200000 INCREMENT BY 10;
CREATE TABLE departments (
    department_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('DEP', '-', (NEXT VALUE FOR dep_seq))),
    department_name VARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE jobs (
    job_id VARCHAR(15) PRIMARY KEY,
    job_title VARCHAR(50) NOT NULL,
    min_salary DECIMAL(10,2) NOT NULL,
    max_salary DECIMAL(10,2) NOT NULL
);

CREATE SEQUENCE emp_seq START WITH 100000 INCREMENT BY 10;
CREATE TABLE employees (
    employee_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('EMP', '-', (NEXT VALUE FOR emp_seq))),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    job_id VARCHAR(15) NOT NULL,
    department_id VARCHAR(15) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    employee_status VARCHAR(50) NOT NULL,
    CONSTRAINT fk_employees_jobs FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    CONSTRAINT fk_employees_departments FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE SEQUENCE cli_seq START WITH 400000 INCREMENT BY 10;
CREATE TABLE clients (
    client_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('CLI', '-', (NEXT VALUE FOR cli_seq))),
    client_uuid UUID NOT NULL UNIQUE DEFAULT (UUID()),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    birthdate DATE,
    notes VARCHAR(255),
    date_registered DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE SEQUENCE service_seq START WITH 500000 INCREMENT BY 10;
CREATE TABLE services (
    service_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('SVC', '-', (NEXT VALUE FOR service_seq))),
    service_uuid UUID NOT NULL UNIQUE DEFAULT (UUID()),
    service_name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    duration_minutes INT NOT NULL,
    base_price DECIMAL(8,2) NOT NULL
);

CREATE SEQUENCE apt_seq START WITH 600000 INCREMENT BY 10;
CREATE TABLE appointments (
    appointment_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('APT', '-', (NEXT VALUE FOR apt_seq))),
    appointment_uuid UUID NOT NULL UNIQUE DEFAULT (UUID()),
    client_id VARCHAR(15) NOT NULL,
    employee_id VARCHAR(15) NOT NULL,
    service_id VARCHAR(15) NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_appointments_clients FOREIGN KEY (client_id) REFERENCES clients(client_id),
    CONSTRAINT fk_appointments_employees FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_appointments_services FOREIGN KEY (service_id) REFERENCES services(service_id)
);

CREATE SEQUENCE rev_seq START WITH 700000 INCREMENT BY 10;
CREATE TABLE reviews (
    review_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('REV', '-', (NEXT VALUE FOR rev_seq))),
    review_uuid UUID NOT NULL UNIQUE DEFAULT (UUID()),
    appointment_id VARCHAR(15) NOT NULL UNIQUE,
    rating INT NOT NULL,
    comment VARCHAR(255),
    review_date DATE NOT NULL DEFAULT (CURDATE()),
    CONSTRAINT fk_reviews_appointments FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

CREATE SEQUENCE inv_seq START WITH 900000 INCREMENT BY 10;
CREATE TABLE invoices (
    invoice_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('INV', '-', (NEXT VALUE FOR inv_seq))),
    invoice_uuid UUID NOT NULL UNIQUE DEFAULT (UUID()),
    appointment_id VARCHAR(15) NOT NULL UNIQUE,
    total_amount DECIMAL(8,2) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    invoice_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_invoices_appointments FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

CREATE USER IF NOT EXISTS 'manager'@'localhost' IDENTIFIED BY 'managerpassword';
GRANT ALL PRIVILEGES ON salon.* TO 'manager'@'localhost';

CREATE USER IF NOT EXISTS 'receptionist'@'localhost' IDENTIFIED BY 'receptionistpassword';
GRANT SELECT, INSERT, UPDATE ON salon.clients TO 'receptionist'@'localhost';
GRANT SELECT, INSERT, UPDATE ON salon.appointments TO 'receptionist'@'localhost';
GRANT SELECT, INSERT, UPDATE ON salon.invoices TO 'receptionist'@'localhost';
GRANT SELECT, INSERT ON salon.reviews TO 'receptionist'@'localhost';
GRANT SELECT ON salon.services TO 'receptionist'@'localhost';
GRANT SELECT (employee_id, first_name, last_name, job_id) ON salon.employees TO 'receptionist'@'localhost';
GRANT INSERT ON salon.cli_seq TO 'receptionist'@'localhost';
GRANT INSERT ON salon.apt_seq TO 'receptionist'@'localhost';
GRANT INSERT ON salon.inv_seq TO 'receptionist'@'localhost';
GRANT INSERT ON salon.rev_seq TO 'receptionist'@'localhost';

CREATE USER IF NOT EXISTS 'accountant'@'localhost' IDENTIFIED BY 'accountantpassword';
GRANT SELECT, INSERT, UPDATE ON salon.invoices TO 'accountant'@'localhost';
GRANT SELECT ON salon.appointments TO 'accountant'@'localhost';
GRANT SELECT ON salon.services TO 'accountant'@'localhost';
GRANT SELECT ON salon.employees TO 'accountant'@'localhost';
GRANT SELECT ON salon.jobs TO 'accountant'@'localhost';
GRANT SELECT (client_id, first_name, last_name) ON salon.clients TO 'accountant'@'localhost';
GRANT INSERT ON salon.inv_seq TO 'accountant'@'localhost';

CREATE USER IF NOT EXISTS 'hairstylist'@'localhost' IDENTIFIED BY 'stylistpassword';
GRANT SELECT ON salon.appointments TO 'hairstylist'@'localhost';
GRANT SELECT ON salon.services TO 'hairstylist'@'localhost';
GRANT SELECT (client_id, first_name, last_name, notes) ON salon.clients TO 'hairstylist'@'localhost';

CREATE USER IF NOT EXISTS 'nailtechnician'@'localhost' IDENTIFIED BY 'nailtechpassword';
GRANT SELECT ON salon.appointments TO 'nailtechnician'@'localhost';
GRANT SELECT ON salon.services TO 'nailtechnician'@'localhost';
GRANT SELECT (client_id, first_name, last_name, notes) ON salon.clients TO 'nailtechnician'@'localhost';
