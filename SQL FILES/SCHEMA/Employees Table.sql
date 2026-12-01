CREATE SEQUENCE id_seq START WITH 10 INCREMENT BY 10;
CREATE TABLE employees (
    employee_id VARCHAR(15) PRIMARY KEY DEFAULT (
        CONCAT(YEAR(CURDATE()), '-', LPAD(NEXT VALUE FOR id_seq, 4, '0'))),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    job_id VARCHAR(10) NOT NULL,
    department_id INT NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    employee_status VARCHAR(50) NOT NULL,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

/*Edited By Emil*/