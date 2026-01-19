-- ===============================================
-- Course Management System (CMS) - Database Setup
-- ===============================================
-- This script creates the database schema for the CMS project
-- Run this script in MySQL to set up the database

-- Create database
DROP DATABASE IF EXISTS cmsdb;
CREATE DATABASE cmsdb;
USE cmsdb;

-- ===============================================
-- Table: users
-- Stores all user information (admin, teacher, student)
-- ===============================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'teacher', 'student'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===============================================
-- Table: courses
-- Stores course information
-- ===============================================
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    syllabus_path VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===============================================
-- Table: enrollments
-- Stores student-course enrollment relationships
-- ===============================================
CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (student_id, course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ===============================================
-- Insert Sample Data
-- ===============================================

-- Insert default admin user
INSERT INTO users (username, password, role) VALUES 
    ('admin', 'admin123', 'admin');

-- Insert sample teachers
INSERT INTO users (username, password, role) VALUES 
    ('dr_john', 'pass123', 'teacher'),
    ('prof_smith', 'pass123', 'teacher'),
    ('dr_alice', 'pass123', 'teacher');

-- Insert sample students
INSERT INTO users (username, password, role) VALUES 
    ('student1', 'pass123', 'student'),
    ('student2', 'pass123', 'student'),
    ('student3', 'pass123', 'student'),
    ('bob_williams', 'pass123', 'student'),
    ('carol_jones', 'pass123', 'student');

-- Insert sample courses
INSERT INTO courses (course_name, teacher_id, syllabus_path) VALUES 
    ('Web Engineering', 2, '/syllabus/web-eng.pdf'),
    ('Database Systems', 3, '/syllabus/database.pdf'),
    ('Software Engineering', 2, NULL),
    ('Computer Networks', 4, '/syllabus/networks.pdf'),
    ('Artificial Intelligence', NULL, NULL);

-- Insert sample enrollments
INSERT INTO enrollments (student_id, course_id) VALUES 
    (5, 1),  -- student1 enrolls in Web Engineering
    (5, 2),  -- student1 enrolls in Database Systems
    (6, 1),  -- student2 enrolls in Web Engineering
    (7, 2),  -- student3 enrolls in Database Systems
    (7, 3),  -- student3 enrolls in Software Engineering
    (8, 1),  -- bob_williams enrolls in Web Engineering
    (9, 2);  -- carol_jones enrolls in Database Systems

-- ===============================================
-- Verify Data
-- ===============================================
SELECT 'Users Table' AS Info;
SELECT * FROM users;

SELECT 'Courses Table' AS Info;
SELECT * FROM courses;

SELECT 'Enrollments Table' AS Info;
SELECT * FROM enrollments;

-- ===============================================
-- Show Statistics
-- ===============================================
SELECT 'Database Statistics' AS Info;
SELECT 
    (SELECT COUNT(*) FROM users WHERE role='admin') AS total_admins,
    (SELECT COUNT(*) FROM users WHERE role='teacher') AS total_teachers,
    (SELECT COUNT(*) FROM users WHERE role='student') AS total_students,
    (SELECT COUNT(*) FROM courses) AS total_courses,
    (SELECT COUNT(*) FROM enrollments) AS total_enrollments;

COMMIT;
