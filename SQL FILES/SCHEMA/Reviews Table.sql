CREATE SEQUENCE rev_seq START WITH 700000 INCREMENT BY 10;
CREATE TABLE reviews (
  review_id VARCHAR(15) PRIMARY KEY DEFAULT (CONCAT('REV', '-', (NEXT VALUE FOR rev_seq))),
  review_uuid UUID NOT NULL UNIQUE DEFAULT UUID_v7(),
  appointment_id VARCHAR(15) NOT NULL UNIQUE,
  rating INT NOT NULL,
  comment VARCHAR(255),
  review_date DATE NOT NULL DEFAULT (CURDATE()),
  CONSTRAINT fk_reviews_appointments FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);


