CREATE TABLE appointments (
    appointment_id UUID PRIMARY KEY DEFAULT UUID_v7(),
    client_id UUID NOT NULL,
    employee_id VARCHAR(15) NOT NULL,
    service_id UUID NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_appointments_clients FOREIGN KEY (client_id) REFERENCES clients(client_id),
    CONSTRAINT fk_appointments_employees FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_appointments_services FOREIGN KEY (service_id) REFERENCES services(service_id)
);
