USE salon;

INSERT INTO departments (department_name)
VALUES
('Management & Operations'),
('Salon Services'),
('Front Desk & Client Experience'),
('Finance');

INSERT INTO jobs (job_id, job_title, min_salary, max_salary)
VALUES
('MGR-100000', 'Salon Manager', 18000.00, 25000.00),
('STY-200000', 'Hair Stylist', 13000.00, 15000.00),
('NLT-300000', 'Nail Technician', 15000.00, 17000.00),
('REC-400000', 'Receptionist', 16000.00, 19000.00),
('ACC-500000', 'Accountant', 18000.00, 22000.00);

INSERT INTO employees (first_name, last_name, job_id, department_id, phone_number, email, hire_date, salary, employee_status)
VALUES
('Andrea', 'Villanueva', 'MGR-100000', (SELECT department_id FROM departments WHERE department_name = 'Management & Operations'), '09181000001', 'andrea.villanueva@salon.com', '2021-03-01', 23000.00, 'Active'),
('Miguel', 'Santos', 'STY-200000', (SELECT department_id FROM departments WHERE department_name = 'Salon Services'), '09181000002', 'miguel.santos@salon.com', '2021-06-15', 14500.00, 'Active'),
('Bea', 'Reyes', 'STY-200000', (SELECT department_id FROM departments WHERE department_name = 'Salon Services'), '09181000003', 'bea.reyes@salon.com', '2023-02-01', 13500.00, 'Active'),
('Joy', 'Mercado', 'NLT-300000', (SELECT department_id FROM departments WHERE department_name = 'Salon Services'), '09181000004', 'joy.mercado@salon.com', '2022-04-20', 16500.00, 'Active'),
('Rina', 'Dizon', 'NLT-300000', (SELECT department_id FROM departments WHERE department_name = 'Salon Services'), '09181000005', 'rina.dizon@salon.com', '2024-01-08', 15500.00, 'Active'),
('Carlo', 'Tan', 'REC-400000', (SELECT department_id FROM departments WHERE department_name = 'Front Desk & Client Experience'), '09181000006', 'carlo.tan@salon.com', '2023-01-16', 17000.00, 'Active'),
('Patricia', 'Lim', 'ACC-500000', (SELECT department_id FROM departments WHERE department_name = 'Finance'), '09181000007', 'patricia.lim@salon.com', '2022-09-12', 20000.00, 'Active');

INSERT INTO clients (first_name, last_name, phone_number, email, birthdate, notes)
VALUES
('Lunella', 'Lufayette', '09112015202', 'moon.girl@gmail.com', '2015-09-15', 'Prefers gentle products. Allergic to strong fragrances.'),
('Kermit', 'Frog', '09519763198', 'kermit.frog@gmail.com', '1955-05-09', 'Prefers a calm appointment and warm water.'),
('Scooby', 'Doo', '09131969197', 'scooby.doo@gmail.com', '1969-09-13', 'Prefers extra snacks and a friendly atmosphere.'),
('Edward', 'Cullen', '09105200508', 'edward.cullen@gmail.com', '1901-06-20', 'Prefers evening appointments and low lighting.'),
('Charlie', 'Chaplin', '09020219147', 'charlie.chaplin@gmail.com', '1889-04-16', 'Prefers classic styles and minimal conversation.');

INSERT INTO services (service_name, category, duration_minutes, base_price)
VALUES
('Haircut', 'Hair', 45, 350.00),
('Hair Color', 'Hair', 120, 1800.00),
('Hair Rebond', 'Hair', 180, 2500.00),
('Blow Dry', 'Hair', 30, 250.00),
('Manicure', 'Nails', 45, 200.00),
('Pedicure', 'Nails', 60, 250.00),
('Gel Manicure', 'Nails', 60, 450.00),
('Nail Art', 'Nails', 30, 150.00);

INSERT INTO appointments (client_id, employee_id, service_id, appointment_date, appointment_time, status)
VALUES
((SELECT client_id FROM clients WHERE phone_number = '09112015202'), (SELECT employee_id FROM employees WHERE email = 'joy.mercado@salon.com'), (SELECT service_id FROM services WHERE service_name = 'Manicure'), '2026-11-18', '10:00:00', 'Completed'),
((SELECT client_id FROM clients WHERE phone_number = '09519763198'), (SELECT employee_id FROM employees WHERE email = 'miguel.santos@salon.com'), (SELECT service_id FROM services WHERE service_name = 'Haircut'), '2026-11-19', '14:00:00', 'Completed'),
((SELECT client_id FROM clients WHERE phone_number = '09131969197'), (SELECT employee_id FROM employees WHERE email = 'bea.reyes@salon.com'), (SELECT service_id FROM services WHERE service_name = 'Blow Dry'), '2026-11-21', '11:00:00', 'Completed'),
((SELECT client_id FROM clients WHERE phone_number = '09105200508'), (SELECT employee_id FROM employees WHERE email = 'miguel.santos@salon.com'), (SELECT service_id FROM services WHERE service_name = 'Hair Color'), '2026-11-24', '17:00:00', 'Completed'),
((SELECT client_id FROM clients WHERE phone_number = '09020219147'), (SELECT employee_id FROM employees WHERE email = 'bea.reyes@salon.com'), (SELECT service_id FROM services WHERE service_name = 'Haircut'), '2026-11-26', '09:30:00', 'Completed'),
((SELECT client_id FROM clients WHERE phone_number = '09519763198'), (SELECT employee_id FROM employees WHERE email = 'rina.dizon@salon.com'), (SELECT service_id FROM services WHERE service_name = 'Pedicure'), '2026-11-28', '15:00:00', 'Cancelled'),
((SELECT client_id FROM clients WHERE phone_number = '09112015202'), (SELECT employee_id FROM employees WHERE email = 'bea.reyes@salon.com'), (SELECT service_id FROM services WHERE service_name = 'Haircut'), '2026-12-06', '10:00:00', 'Scheduled'),
((SELECT client_id FROM clients WHERE phone_number = '09105200508'), (SELECT employee_id FROM employees WHERE email = 'joy.mercado@salon.com'), (SELECT service_id FROM services WHERE service_name = 'Manicure'), '2026-12-09', '18:00:00', 'Scheduled');

INSERT INTO reviews (appointment_id, rating, comment, review_date)
VALUES
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09112015202') AND appointment_date = '2026-11-18'), 5, 'Gentle products and no strong smells. Very happy.', '2026-11-18'),
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09519763198') AND appointment_date = '2026-11-19'), 4, 'Calm and relaxing. Water was nice and warm.', '2026-11-20'),
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09131969197') AND appointment_date = '2026-11-21'), 5, 'Friendly staff and they had snacks.', '2026-11-21'),
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09105200508') AND appointment_date = '2026-11-24'), 4, 'Good color. Appreciated the evening slot.', '2026-11-25'),
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09020219147') AND appointment_date = '2026-11-26'), 3, NULL, '2026-11-27');

INSERT INTO invoices (appointment_id, total_amount, payment_method, payment_status, invoice_date)
VALUES
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09112015202') AND appointment_date = '2026-11-18'), 200.00, 'Cash', 'Paid', '2026-11-18 10:50:00'),
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09519763198') AND appointment_date = '2026-11-19'), 350.00, 'Card', 'Paid', '2026-11-19 14:50:00'),
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09131969197') AND appointment_date = '2026-11-21'), 250.00, 'E-wallet', 'Paid', '2026-11-21 11:35:00'),
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09105200508') AND appointment_date = '2026-11-24'), 1800.00, 'Card', 'Paid', '2026-11-24 19:05:00'),
((SELECT appointment_id FROM appointments WHERE client_id = (SELECT client_id FROM clients WHERE phone_number = '09020219147') AND appointment_date = '2026-11-26'), 350.00, 'Cash', 'Pending', '2026-11-26 10:20:00');
