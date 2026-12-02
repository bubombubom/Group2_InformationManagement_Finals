CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    employee_id INT NOT NULL,
    service_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_appointments_clients FOREIGN KEY (client_id) REFERENCES clients(client_id),
    CONSTRAINT fk_appointments_employees FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_appointments_services FOREIGN KEY (service_id) REFERENCES services(service_id)
) AUTO_INCREMENT = 200000;
