INSERT INTO jobs (job_id, job_title, min_salary, max_salary)
VALUES
('MGR-100000', 'Salon Manager', 40000.00, 60000.00),
('STY-200000', 'Hair Stylist', 18000.00, 35000.00),
('NLT-300000', 'Nail Technician', 15000.00, 25000.00),
('REC-400000', 'Receptionist', 13000.00, 20000.00),
('ACC-500000', 'Accountant', 25000.00, 40000.00),
('MKT-600000', 'Marketing Assistant', 18000.00, 28000.00);

SELECT * FROM jobs
ORDER BY job_id ASC;
