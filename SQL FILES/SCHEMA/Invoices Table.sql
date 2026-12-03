CREATE SEQUENCE inv_seq START WITH 900000 INCREMENT BY 10;
CREATE TABLE invoices (
    invoice_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('INV', '-', (NEXT VALUE FOR inv_seq))),
    invoice_uuid UUID  NOT NULL UNIQUE DEFAULT UUID_v7(),
    appointment_id VARCHAR(15) NOT NULL UNIQUE,
    total_amount DECIMAL(8,2) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    invoice_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_invoices_appointments FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
