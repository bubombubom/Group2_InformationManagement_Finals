CREATE TABLE reviews (
  review_id UUID PRIMARY KEY DEFAULT UUID_v7(),
  appointment_id UUID NOT NULL UNIQUE,
  rating INT NOT NULL,
  comment VARCHAR(255),
  review_date DATE NOT NULL DEFAULT (CURDATE()),
  CONSTRAINT fk_reviews_appointments FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);


