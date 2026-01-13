-- Passwords are 'password' hashed with BCrypt (Cost 10)
-- $2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG

-- Patients
--  (Assuming DB schema has role column now, or we rely on hibernate to add it)
-- Note: 'role' column is added by Entity update.
INSERT IGNORE INTO patients (id, first_name, last_name, email, password, phone, date_of_birth, address, role) VALUES 
(1, 'Alice', 'Smith', 'alice@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0101', '1985-04-12', '123 Maple St', 'PATIENT'),
(2, 'Bob', 'Jones', 'bob@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0102', '1990-06-25', '456 Oak Ave', 'PATIENT'),
(3, 'Charlie', 'Brown', 'charlie@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0103', '1982-11-08', '789 Pine Rd', 'PATIENT'),
(4, 'Diana', 'Prince', 'diana@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0104', '1995-02-14', '321 Birch Ln', 'PATIENT'),
(5, 'Evan', 'Wright', 'evan@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0105', '1978-09-30', '654 Cedar Blvd', 'PATIENT'),
(6, 'Fiona', 'Gallagher', 'fiona@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0106', '1992-01-20', '987 Elm St', 'PATIENT'),
(7, 'George', 'Miller', 'george@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0107', '1988-07-04', '159 Spruce Ct', 'PATIENT'),
(8, 'Hannah', 'Baker', 'hannah@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0108', '1999-12-01', '753 Willow Way', 'PATIENT'),
(9, 'Ian', 'Curtis', 'ian@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0109', '1980-05-15', '951 Aspen Dr', 'PATIENT'),
(10, 'Julia', 'Roberts', 'julia@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0110', '1975-10-28', '357 Cherry Ln', 'PATIENT'),
(11, 'Admin', 'User', 'admin@example.com', '$2a$10$dXJ3SW6G7P50lGmMkkmwe.20cQQubK3.HZWzG3YB1tlRy.fqvM/BG', '555-0000', '1980-01-01', 'Admin HQ', 'ADMIN');

-- Doctors
INSERT IGNORE INTO doctors (id, first_name, last_name, specialization, email, phone, years_of_experience, consultation_fee) VALUES 
(1, 'Gregory', 'House', 'Diagnostic Medicine', 'house@clinic.com', '555-0201', 20, 500.00),
(2, 'Meredith', 'Grey', 'General Surgery', 'grey@clinic.com', '555-0202', 15, 300.00),
(3, 'Derek', 'Shepherd', 'Neurosurgery', 'shepherd@clinic.com', '555-0203', 18, 450.00),
(4, 'Cristina', 'Yang', 'Cardiothoracic Surgery', 'yang@clinic.com', '555-0204', 12, 400.00),
(5, 'John', 'Watson', 'General Practice', 'watson@clinic.com', '555-0205', 10, 150.00),
(6, 'Stephen', 'Strange', 'Neurosurgery', 'strange@clinic.com', '555-0206', 15, 600.00),
(7, 'Leonard', 'McCoy', 'Space Medicine', 'mccoy@clinic.com', '555-0207', 25, 200.00),
(8, 'Doogie', 'Howser', 'Pediatrics', 'howser@clinic.com', '555-0208', 5, 120.00),
(9, 'Michaela', 'Quinn', 'General Practice', 'quinn@clinic.com', '555-0209', 8, 100.00),
(10, 'Hawkeye', 'Pierce', 'Trauma Surgery', 'pierce@clinic.com', '555-0210', 12, 180.00);

-- Appointments (Assuming simple dates in future/past relative to now, but keep explicit for SQL)
-- Dates are hardcoded for 2026-02-01 onwards to be safe given current time 2026-01-12
INSERT IGNORE INTO appointments (id, patient_id, doctor_id, appointment_date, appointment_time, status, symptoms, notes) VALUES 
(1, 1, 1, '2026-02-01', '09:00:00', 'PENDING', 'Leg pain', 'Initial consultation'),
(2, 2, 2, '2026-02-01', '10:00:00', 'CONFIRMED', 'Stomach ache', 'Follow up'),
(3, 3, 3, '2026-02-01', '11:00:00', 'PENDING', 'Headache', 'Migraine check'),
(4, 4, 4, '2026-02-02', '09:00:00', 'COMPLETED', 'Chest pain', 'Routine checkup'),
(5, 5, 5, '2026-02-02', '14:00:00', 'CANCELLED', 'Fever', 'Rescheduled from last week'),
(6, 6, 6, '2026-02-03', '15:00:00', 'PENDING', 'Dizziness', NULL),
(7, 7, 7, '2026-02-03', '16:00:00', 'CONFIRMED', 'Back pain', 'Physio required'),
(8, 8, 8, '2026-02-04', '10:00:00', 'PENDING', 'Cough', 'Seasonal flu suspected'),
(9, 9, 9, '2026-02-04', '11:30:00', 'PENDING', 'Skin rash', 'Derm referral'),
(10, 10, 10, '2026-02-05', '09:30:00', 'CONFIRMED', 'Joint pain', 'Arthritis check');
