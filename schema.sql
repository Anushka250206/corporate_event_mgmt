-- =============================================
-- Corporate Event Management System - Schema
-- =============================================

CREATE DATABASE IF NOT EXISTS corporate_events;
USE corporate_events;

CREATE TABLE IF NOT EXISTS companies (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    address VARCHAR(500),
    industry VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS departments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    company_id BIGINT NOT NULL,
    FOREIGN KEY (company_id) REFERENCES companies(id)
);

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('ADMIN','ORGANIZER','ATTENDEE') NOT NULL DEFAULT 'ATTENDEE',
    company_id BIGINT,
    department_id BIGINT,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (company_id) REFERENCES companies(id),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE IF NOT EXISTS events (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    event_date DATETIME NOT NULL,
    location VARCHAR(255) NOT NULL,
    category ENUM('CONFERENCE','WORKSHOP','SEMINAR','TEAM_BUILDING','NETWORKING','OTHER'),
    status ENUM('UPCOMING','ONGOING','COMPLETED','CANCELLED') DEFAULT 'UPCOMING',
    seat_limit INT NOT NULL,
    registered_count INT DEFAULT 0,
    organizer_id BIGINT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (organizer_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS registrations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    event_id BIGINT NOT NULL,
    status ENUM('REGISTERED','CANCELLED','ATTENDED') DEFAULT 'REGISTERED',
    registered_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_registration (user_id, event_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (event_id) REFERENCES events(id)
);

CREATE TABLE IF NOT EXISTS feedback (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    event_id BIGINT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_feedback (user_id, event_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (event_id) REFERENCES events(id)
);

-- =============================================
-- Sample Data
-- =============================================

INSERT INTO companies (name, address, industry) VALUES
('TechCorp India', 'Bangalore, Karnataka', 'Information Technology'),
('GlobalFinance Ltd', 'Mumbai, Maharashtra', 'Finance'),
('HealthFirst Pvt Ltd', 'Pune, Maharashtra', 'Healthcare');

INSERT INTO departments (name, company_id) VALUES
('Engineering', 1), ('HR', 1), ('Marketing', 1),
('Operations', 2), ('Finance', 2),
('R&D', 3), ('Administration', 3);

-- Passwords are BCrypt of "password123"
INSERT INTO users (full_name, email, password, role, company_id, department_id) VALUES
('Admin User', 'admin@corp.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBpwTpHJCHZa0S', 'ADMIN', 1, 2),
('Rajesh Organizer', 'organizer@corp.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBpwTpHJCHZa0S', 'ORGANIZER', 1, 1),
('Priya Attendee', 'priya@corp.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBpwTpHJCHZa0S', 'ATTENDEE', 2, 4),
('Amit Kumar', 'amit@corp.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBpwTpHJCHZa0S', 'ATTENDEE', 1, 3),
('Sneha Sharma', 'sneha@corp.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBpwTpHJCHZa0S', 'ORGANIZER', 3, 6);

INSERT INTO events (title, description, event_date, location, category, status, seat_limit, registered_count, organizer_id) VALUES
('Annual Tech Summit 2025', 'A grand annual gathering of technology leaders discussing AI, cloud, and digital transformation trends.', '2025-09-15 09:00:00', 'Bangalore Convention Centre', 'CONFERENCE', 'UPCOMING', 300, 0, 2),
('Leadership & Communication Workshop', 'Hands-on workshop focused on improving leadership communication and team collaboration skills.', '2025-08-10 10:00:00', 'TechCorp Training Hall, Bangalore', 'WORKSHOP', 'UPCOMING', 50, 0, 5),
('Q3 Strategy Seminar', 'Internal seminar presenting Q3 strategy roadmaps and department OKRs.', '2025-07-20 14:00:00', 'GlobalFinance HQ, Mumbai', 'SEMINAR', 'UPCOMING', 80, 0, 2),
('Team Building Retreat 2025', 'Outdoor team building activities to strengthen cross-department collaboration.', '2025-08-25 08:00:00', 'Lonavala Resort, Maharashtra', 'TEAM_BUILDING', 'UPCOMING', 60, 0, 5),
('Industry Networking Night', 'Evening networking event for professionals across industries.', '2025-07-05 18:00:00', 'The Leela, Pune', 'NETWORKING', 'COMPLETED', 150, 120, 2);

INSERT INTO registrations (user_id, event_id, status) VALUES
(3, 5, 'ATTENDED'),
(4, 5, 'ATTENDED'),
(1, 1, 'REGISTERED'),
(3, 1, 'REGISTERED');

INSERT INTO feedback (user_id, event_id, rating, comment) VALUES
(3, 5, 5, 'Excellent networking event! Met so many industry leaders. Highly recommend.'),
(4, 5, 4, 'Great event, good ambiance. Could use better food options next time.');
