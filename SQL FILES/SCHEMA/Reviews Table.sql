CREATE TABLE reviews (
  review_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL UNIQUE,
  rating INT NOT NULL,
  comment VARCHAR(255),
  review_date DATE NOT NULL DEFAULT (CURDATE()),
  CONSTRAINT fk_reviews_appointments FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);


