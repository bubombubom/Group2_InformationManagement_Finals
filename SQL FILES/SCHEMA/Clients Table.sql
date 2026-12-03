CREATE TABLE clients (
    client_id UUID PRIMARY KEY DEFAULT UUID_v7(),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    birthdate DATE,
    notes VARCHAR(255),
    date_registered DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
