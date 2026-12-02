CREATE TABLE reviews (
  review_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL UNIQUE,
  rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
  comment VARCHAR(255),
  review_date DATE NOT NULL DEFAULT (CURDATE()),
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

/*Benjamin*/
