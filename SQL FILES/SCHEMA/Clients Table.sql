CREATE SEQUENCE cli_seq START WITH 400000 INCREMENT BY 10;
CREATE TABLE clients (
    client_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('CLI', '-', (NEXT VALUE FOR cli_seq))),
    client_uuid UUID DEFAULT UUID_v7(),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    birthdate DATE,
    notes VARCHAR(255),
    date_registered DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
