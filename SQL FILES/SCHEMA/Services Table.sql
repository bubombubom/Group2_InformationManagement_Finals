CREATE TABLE services (
    service_id UUID PRIMARY KEY DEFAULT UUID_v7(),
    service_name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    duration_minutes INT NOT NULL,
    base_price DECIMAL(8,2) NOT NULL
);

