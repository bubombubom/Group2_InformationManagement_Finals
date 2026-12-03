CREATE TABLE invoices (
    invoice_id UUID PRIMARY KEY DEFAULT UUID_v7(),
    appointment_id UUID NOT NULL UNIQUE,
    total_amount DECIMAL(8,2) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    invoice_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_invoices_appointments FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
