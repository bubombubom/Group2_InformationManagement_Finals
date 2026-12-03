CREATE TABLE jobs (
    job_id VARCHAR(10) PRIMARY KEY,
    job_title VARCHAR(50) NOT NULL,
    min_salary DECIMAL(10,2) NOT NULL,
    max_salary DECIMAL(10,2) NOT NULL
);

INSERT INTO jobs (job_id, job_title, min_salary, max_salary)
VALUES
('MGR500010', 'Salon Manager', 40000.00, 60000.00),
('STY500020', 'Hair Stylist', 18000.00, 35000.00),
('NLT500030', 'Nail Technician', 15000.00, 25000.00),
('REC500040', 'Receptionist', 13000.00, 20000.00),
('INV500050', 'Inventory Clerk', 14000.00, 20000.00),
('ACC500060', 'Accountant', 25000.00, 40000.00),
('OFS500070', 'Office Staff', 13000.00, 20000.00),
('MKT500080', 'Marketing Assistant', 18000.00, 28000.00);

/*Select Every Job*/
SELECT * FROM jobs
ORDER BY job_id ASC;
