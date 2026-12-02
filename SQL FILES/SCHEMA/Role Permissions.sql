CREATE USER 'manager'@'localhost' IDENTIFIED BY 'managerpassword';
GRANT ALL PRIVILEGES ON salon.* TO 'manager'@'localhost';

CREATE USER 'receptionist'@'localhost' IDENTIFIED BY 'receptionistpassword';
GRANT SELECT, INSERT, UPDATE ON salon.clients TO 'receptionist'@'localhost';
GRANT SELECT, INSERT, UPDATE ON salon.appointments TO 'receptionist'@'localhost';
GRANT SELECT, INSERT, UPDATE ON salon.invoices TO 'receptionist'@'localhost';
GRANT SELECT ON salon.services TO 'receptionist'@'localhost';
GRANT SELECT (employee_id, first_name, last_name, job_id) ON salon.employees TO 'receptionist'@'localhost';

CREATE USER 'accountant'@'localhost' IDENTIFIED BY 'accountantpassword';
GRANT SELECT, INSERT, UPDATE ON salon.invoices TO 'accountant'@'localhost';
GRANT SELECT ON salon.appointments TO 'accountant'@'localhost';
GRANT SELECT ON salon.services TO 'accountant'@'localhost';
GRANT SELECT ON salon.employees TO 'accountant'@'localhost';
GRANT SELECT ON salon.jobs TO 'accountant'@'localhost';

CREATE USER 'hairstylist'@'localhost' IDENTIFIED BY 'stylistpassword';
GRANT SELECT ON salon.appointments TO 'hairstylist'@'localhost';
GRANT SELECT ON salon.services TO 'hairstylist'@'localhost';
GRANT SELECT (client_id, first_name, last_name, notes) ON salon.clients TO 'hairstylist'@'localhost';

CREATE USER 'nailtechnician'@'localhost' IDENTIFIED BY 'nailtechpassword';
GRANT SELECT ON salon.appointments TO 'nailtechnician'@'localhost';
GRANT SELECT ON salon.services TO 'nailtechnician'@'localhost';
GRANT SELECT (client_id, first_name, last_name, notes) ON salon.clients TO 'nailtechnician'@'localhost';

CREATE USER 'marketing'@'localhost' IDENTIFIED BY 'marketingpassword';
GRANT SELECT ON salon.reviews TO 'marketing'@'localhost';
GRANT SELECT ON salon.services TO 'marketing'@'localhost';
GRANT SELECT (client_id, first_name, last_name, email, phone_number, birthdate) ON salon.clients TO 'marketing'@'localhost';