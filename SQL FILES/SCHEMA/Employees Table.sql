CREATE SEQUENCE emp_seq START WITH 100000 INCREMENT BY 10;
CREATE TABLE employees (
    employee_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('EMP', '-', (NEXT VALUE FOR emp_seq))),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    job_id VARCHAR(10) NOT NULL,
    department_id VARCHAR(10) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    employee_status VARCHAR(50) NOT NULL,
    CONSTRAINT fk_employees_jobs FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    CONSTRAINT fk_employees_departments FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
