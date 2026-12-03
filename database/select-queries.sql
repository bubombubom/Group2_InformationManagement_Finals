USE salon;

/*Selects services under a certain price*/
SELECT service_name, category, duration_minutes, base_price
FROM services
WHERE base_price < 300
ORDER BY duration_minutes ASC;

/*Selects scheduled appointments using the client's name*/
SELECT c.first_name, c.last_name, a.appointment_date, a.appointment_time
FROM appointments a
JOIN clients c ON a.client_id = c.client_id
WHERE a.status = 'Scheduled'
ORDER BY a.appointment_date;

/*Counts invoices and sums total billed per service category*/
SELECT s.category, COUNT(i.invoice_id) AS invoices, SUM(i.total_amount) AS total_billed
FROM invoices i
JOIN appointments a ON i.appointment_id = a.appointment_id
JOIN services s ON a.service_id = s.service_id
GROUP BY s.category
ORDER BY total_billed DESC;

/*Average rating of each employee, with their job title*/
SELECT CONCAT(e.first_name, ' ', e.last_name) AS employee, j.job_title,
       COUNT(r.review_id) AS reviews, ROUND(AVG(r.rating), 2) AS avg_rating
FROM reviews r
JOIN appointments a ON r.appointment_id = a.appointment_id
JOIN employees e ON a.employee_id = e.employee_id
JOIN jobs j ON e.job_id = j.job_id
GROUP BY e.employee_id, e.first_name, e.last_name, j.job_title
ORDER BY avg_rating DESC;

/*Selects employees earning above the average salary*/
SELECT first_name, last_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

/*Selects employees part of a hair service*/
SELECT first_name, last_name
FROM employees
WHERE employee_id IN (
    SELECT employee_id
    FROM appointments
    WHERE service_id IN (SELECT service_id FROM services WHERE category = 'Hair')
);

/*Selects services that have never been booked*/
SELECT s.service_name, s.base_price
FROM services s
WHERE NOT EXISTS (
    SELECT 1
    FROM appointments a
    WHERE a.service_id = s.service_id
);

/*Shows one contact list of all clients and employees*/
SELECT first_name, last_name, phone_number
FROM clients
UNION
SELECT first_name, last_name, phone_number
FROM employees
ORDER BY last_name;

/*Shows clients with a completed visit but nothing scheduled*/
SELECT c.first_name, c.last_name
FROM clients c
JOIN appointments a ON c.client_id = a.client_id
WHERE a.status = 'Completed'
EXCEPT
SELECT c.first_name, c.last_name
FROM clients c
JOIN appointments a ON c.client_id = a.client_id
WHERE a.status = 'Scheduled';