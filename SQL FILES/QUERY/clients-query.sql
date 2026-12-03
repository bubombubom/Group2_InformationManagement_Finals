INSERT INTO clients (first_name, last_name, phone_number, email, birthdate, notes)
VALUES 
('Lunella', 'Lufayette', '09112015202', 'moon.girl@gmail.com', '2015-09-15', 'Prefers gentle products. Allergic to strong fragrances.'),
('Kermit', 'Frog', '09519763198', 'kermit.frog@gmail.com', '1955-05-09', 'Prefers a calm appointment and warm water.'),
('Scooby', 'Doo', '09131969197', 'scooby.doo@gmail.com', '1969-09-13', 'Prefers extra snacks and a friendly atmosphere.'),
('Edward', 'Cullen', '09105200508', 'edward.cullen@gmail.com', '1901-06-20', 'Prefers evening appointments and low lighting.'),
('Charlie', 'Chaplin', '09020219147', 'charlie.chaplin@gmail.com', '1889-04-16', 'Prefers classic styles and minimal conversation.');

SELECT * FROM clients
ORDER BY client_id ASC;