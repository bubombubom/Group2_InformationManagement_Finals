CREATE SEQUENCE service_seq START WITH 500000 INCREMENT BY 10;
CREATE TABLE services (
    service_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('SVC', '-', (NEXT VALUE FOR service_seq))),
    service_uuid UUID NOT NULL UNIQUE DEFAULT UUID_v7(),
    service_name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    duration_minutes INT NOT NULL,
    base_price DECIMAL(8,2) NOT NULL
);

