CREATE SEQUENCE cli_seq START WITH 500000 INCREMENT BY 10;
CREATE TABLE clients (
    client_id INT PRIMARY KEY DEFAULT (NEXT VALUE FOR cli_seq),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    birthdate DATE,
    notes VARCHAR(255),
    date_registered DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

/*Benjamin*/