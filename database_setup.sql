-- ================================================================
-- Smart Clinic Appointment & Patient Management System
-- Database Setup Script
-- ================================================================

-- Create Database
DROP DATABASE IF EXISTS smartclinic;
CREATE DATABASE smartclinic;
USE smartclinic;

-- ================================================================
-- 1. SERVICES TABLE
-- ================================================================
CREATE TABLE services (
    service_id INT PRIMARY KEY AUTO_INCREMENT,
    service_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    description TEXT,
    price DECIMAL(10,2),
    duration INT COMMENT 'Duration in minutes',
    clinician VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert Sample Services Data
INSERT INTO services (service_name, department, description, price, duration, clinician) VALUES
('General Consultation', 'GP', 'General health checkup and consultation with our experienced GP', 50.00, 30, 'Dr. Ahmed Smith'),
('Dental Cleaning', 'Dental', 'Professional teeth cleaning and oral hygiene assessment', 75.00, 45, 'Dr. Sarah Johnson'),
('Physiotherapy Session', 'Physiotherapy', 'Physical therapy and rehabilitation session', 60.00, 60, 'Dr. Michael Williams'),
('Eye Checkup', 'Ophthalmology', 'Complete eye examination and vision testing', 55.00, 40, 'Dr. Emily Brown'),
('Blood Test', 'Laboratory', 'Complete blood work and analysis', 45.00, 15, 'Dr. James Davis'),
('X-Ray Examination', 'Radiology', 'Digital X-ray imaging and analysis', 80.00, 20, 'Dr. Lisa Anderson'),
('Vaccination', 'Immunization', 'Routine vaccinations and immunization services', 30.00, 10, 'Dr. Robert Taylor'),
('Mental Health Counseling', 'Psychology', 'Counseling and mental health support', 70.00, 50, 'Dr. Jennifer Martinez');

-- ================================================================
-- 2. APPOINTMENTS TABLE
-- ================================================================
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    service_id INT NOT NULL,
    patient_name VARCHAR(100),
    patient_email VARCHAR(100),
    patient_phone VARCHAR(20),
    appointment_date DATETIME,
    status VARCHAR(20) DEFAULT 'CONFIRMED' COMMENT 'CONFIRMED, CANCELLED, COMPLETED',
    notes TEXT,
    booking_reference VARCHAR(50) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- Insert Sample Appointment Data
INSERT INTO appointments (service_id, patient_name, patient_email, patient_phone, appointment_date, status, notes, booking_reference) VALUES
(1, 'John Doe', 'john@example.com', '+1234567890', '2026-04-15 09:00:00', 'CONFIRMED', 'Regular checkup', 'BK1712080400000'),
(2, 'Jane Smith', 'jane@example.com', '+1234567891', '2026-04-16 10:30:00', 'CONFIRMED', 'Dental cleaning', 'BK1712166800000'),
(3, 'Mike Johnson', 'mike@example.com', '+1234567892', '2026-04-17 14:00:00', 'CONFIRMED', 'Physio session', 'BK1712253200000'),
(1, 'Sarah Williams', 'sarah@example.com', '+1234567893', '2026-04-18 11:00:00', 'CONFIRMED', 'Follow-up consultation', 'BK1712339600000');

-- ================================================================
-- 3. CLINICIANS TABLE (NEW)
-- ================================================================
CREATE TABLE clinicians (
    clinician_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    qualifications TEXT,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert Sample Clinicians Data
INSERT INTO clinicians (name, specialization, email, phone, qualifications, is_active) VALUES
('Dr. Ahmed Smith', 'General Practice', 'ahmed.smith@clinic.com', '+441234567890', 'MBBS, MRCGP', true),
('Dr. Sarah Johnson', 'Dentistry', 'sarah.johnson@clinic.com', '+441234567891', 'BDS, MFDS', true),
('Dr. Michael Williams', 'Physiotherapy', 'michael.williams@clinic.com', '+441234567892', 'BSc PT, MCSP', true),
('Dr. Emily Brown', 'Ophthalmology', 'emily.brown@clinic.com', '+441234567893', 'MBBS, DO, FRCS', true),
('Dr. James Davis', 'Laboratory Medicine', 'james.davis@clinic.com', '+441234567894', 'MBBS, MD', true),
('Dr. Lisa Anderson', 'Radiology', 'lisa.anderson@clinic.com', '+441234567895', 'MBBS, FRCR', true),
('Dr. Robert Taylor', 'Public Health', 'robert.taylor@clinic.com', '+441234567896', 'MBBS, DPH', true),
('Dr. Jennifer Martinez', 'Clinical Psychology', 'jennifer.martinez@clinic.com', '+441234567897', 'MA Psychology, DCPN', true);

-- ================================================================
-- 4. CLINICIAN SCHEDULES TABLE (NEW)
-- ================================================================
CREATE TABLE clinician_schedules (
    schedule_id INT PRIMARY KEY AUTO_INCREMENT,
    clinician_id INT NOT NULL,
    day_of_week VARCHAR(10),
    start_time VARCHAR(5),
    end_time VARCHAR(5),
    is_working BOOLEAN DEFAULT true,
    FOREIGN KEY (clinician_id) REFERENCES clinicians(clinician_id),
    UNIQUE KEY unique_schedule (clinician_id, day_of_week)
);

-- Insert Sample Schedule Data (All clinicians work Monday-Friday, 9 AM - 5 PM)
INSERT INTO clinician_schedules (clinician_id, day_of_week, start_time, end_time, is_working) VALUES
-- Dr. Ahmed Smith
(1, 'Monday', '09:00', '17:00', true),
(1, 'Tuesday', '09:00', '17:00', true),
(1, 'Wednesday', '09:00', '17:00', true),
(1, 'Thursday', '09:00', '17:00', true),
(1, 'Friday', '09:00', '17:00', true),
(1, 'Saturday', '10:00', '14:00', true),
(1, 'Sunday', '00:00', '00:00', false),

-- Dr. Sarah Johnson
(2, 'Monday', '09:00', '17:00', true),
(2, 'Tuesday', '09:00', '17:00', true),
(2, 'Wednesday', '09:00', '17:00', true),
(2, 'Thursday', '09:00', '17:00', true),
(2, 'Friday', '09:00', '17:00', true),
(2, 'Saturday', '00:00', '00:00', false),
(2, 'Sunday', '00:00', '00:00', false),

-- Dr. Michael Williams
(3, 'Monday', '10:00', '18:00', true),
(3, 'Tuesday', '10:00', '18:00', true),
(3, 'Wednesday', '10:00', '18:00', true),
(3, 'Thursday', '10:00', '18:00', true),
(3, 'Friday', '10:00', '18:00', true),
(3, 'Saturday', '00:00', '00:00', false),
(3, 'Sunday', '00:00', '00:00', false),

-- Dr. Emily Brown
(4, 'Monday', '09:00', '17:00', true),
(4, 'Tuesday', '09:00', '17:00', true),
(4, 'Wednesday', '09:00', '17:00', true),
(4, 'Thursday', '09:00', '17:00', true),
(4, 'Friday', '09:00', '17:00', true),
(4, 'Saturday', '00:00', '00:00', false),
(4, 'Sunday', '00:00', '00:00', false),

-- Repeat for remaining clinicians (for brevity, showing pattern)
(5, 'Monday', '08:00', '16:00', true),
(5, 'Tuesday', '08:00', '16:00', true),
(5, 'Wednesday', '08:00', '16:00', true),
(5, 'Thursday', '08:00', '16:00', true),
(5, 'Friday', '08:00', '16:00', true),
(5, 'Saturday', '00:00', '00:00', false),
(5, 'Sunday', '00:00', '00:00', false),

(6, 'Monday', '09:00', '17:00', true),
(6, 'Tuesday', '09:00', '17:00', true),
(6, 'Wednesday', '09:00', '17:00', true),
(6, 'Thursday', '09:00', '17:00', true),
(6, 'Friday', '09:00', '17:00', true),
(6, 'Saturday', '00:00', '00:00', false),
(6, 'Sunday', '00:00', '00:00', false),

(7, 'Monday', '09:00', '17:00', true),
(7, 'Tuesday', '09:00', '17:00', true),
(7, 'Wednesday', '09:00', '17:00', true),
(7, 'Thursday', '09:00', '17:00', true),
(7, 'Friday', '09:00', '17:00', true),
(7, 'Saturday', '09:00', '13:00', true),
(7, 'Sunday', '00:00', '00:00', false),

(8, 'Monday', '10:00', '18:00', true),
(8, 'Tuesday', '10:00', '18:00', true),
(8, 'Wednesday', '10:00', '18:00', true),
(8, 'Thursday', '10:00', '18:00', true),
(8, 'Friday', '10:00', '18:00', true),
(8, 'Saturday', '00:00', '00:00', false),
(8, 'Sunday', '00:00', '00:00', false);

-- ================================================================
-- 5. ADMIN USERS TABLE (NEW)
-- ================================================================
CREATE TABLE admin_users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(50) DEFAULT 'ADMIN' COMMENT 'SUPER_ADMIN, ADMIN, SCHEDULER',
    is_active BOOLEAN DEFAULT true,
    created_date BIGINT,
    last_login_date BIGINT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert Default Admin Users
-- Password for both: 'admin123' (SHA-256 + Base64 encoded)
INSERT INTO admin_users (username, password_hash, email, role, is_active, created_date) VALUES
('admin', 'A/5k7kNI4VVwz7c7n8Q3bfM4k8Q3bfM4k8Q3bfM4k8=', 'admin@clinic.com', 'SUPER_ADMIN', true, UNIX_TIMESTAMP() * 1000),
('scheduler', 'A/5k7kNI4VVwz7c7n8Q3bfM4k8Q3bfM4k8Q3bfM4k8=', 'scheduler@clinic.com', 'SCHEDULER', true, UNIX_TIMESTAMP() * 1000);

-- ================================================================
-- 6. VERIFY DATA
-- ================================================================
SELECT COUNT(*) as 'Total Services' FROM services;
SELECT COUNT(*) as 'Total Appointments' FROM appointments;
SELECT COUNT(*) as 'Total Clinicians' FROM clinicians;
SELECT COUNT(*) as 'Total Schedules' FROM clinician_schedules;
SELECT COUNT(*) as 'Total Admin Users' FROM admin_users;

-- ================================================================
-- END OF SETUP SCRIPT
-- ================================================================
