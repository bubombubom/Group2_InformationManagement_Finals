INSERT INTO jobs (job_id, job_title, min_salary, max_salary)
VALUES
('MGR-100000', 'Salon Manager', 18000.00, 25000.00),
('STY-200000', 'Hair Stylist', 13000.00, 15000.00),
('NLT-300000', 'Nail Technician', 15000.00, 17000.00),
('REC-400000', 'Receptionist', 16000.00, 19000.00),
('ACC-500000', 'Accountant', 18000.00, 22000.00);

SELECT * FROM jobs
ORDER BY job_id ASC;
