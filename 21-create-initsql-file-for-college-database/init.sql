-- ==========================================================
-- Lab 21: Database Initialization Script (init.sql)
-- Database: college
-- ==========================================================

-- 1. Clean up old schema if exists
DROP TABLE IF EXISTS students CASCADE;

-- 2. Create students table schema with constraints
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    major VARCHAR(50) DEFAULT 'General Studies',
    enrollment_date DATE DEFAULT CURRENT_DATE,
    gpa NUMERIC(3, 2) CHECK (gpa >= 0.0 AND gpa <= 4.0)
);

-- 3. Seed initial student records
INSERT INTO students (first_name, last_name, email, major, gpa) VALUES
('John', 'Doe', 'john.doe@college.edu', 'Computer Science', 3.85),
('Jane', 'Smith', 'jane.smith@college.edu', 'Electrical Engineering', 3.90),
('Alex', 'Johnson', 'alex.j@college.edu', 'Mechanical Engineering', 3.45),
('Emily', 'Davis', 'emily.d@college.edu', 'Mathematics', 3.95),
('Michael', 'Brown', 'michael.b@college.edu', 'Computer Science', 3.20);
