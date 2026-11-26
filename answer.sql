
-- ==========================================
-- WEEK 1 MYSQL DATABASE ASSIGNMENT
-- Project: School Management System
-- Database: school_management
-- ==========================================

-- 1. Create a new database
CREATE DATABASE school_management;

-- 2. Display all available databases
SHOW DATABASES;

-- 3. Select the database to use
USE school_management;

-- 4. Create Students table
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

-- 5. Create Teachers table
CREATE TABLE Teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    subject VARCHAR(100),
    email VARCHAR(100) UNIQUE
);

-- 6. Create Courses table
CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    teacher_id INT,
    FOREIGN KEY (teacher_id)
        REFERENCES Teachers(teacher_id)
);

-- 7. Create Enrollments table
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id)
        REFERENCES Students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES Courses(course_id)
);

-- 8. Display all tables
SHOW TABLES;

-- 9. Display the structure of Students table
DESCRIBE Students;

-- 10. Display the structure of Teachers table
DESCRIBE Teachers;

-- 11. Display the structure of Courses table
DESCRIBE Courses;

-- 12. Display the structure of Enrollments table
DESCRIBE Enrollments;

-- 13. Insert sample students
INSERT INTO Students
(first_name, last_name, gender, date_of_birth, email)
VALUES
('John', 'Kamau', 'Male', '2005-04-12', 'john@gmail.com'),
('Mary', 'Wanjiku', 'Female', '2006-08-20', 'mary@gmail.com'),
('Peter', 'Otieno', 'Male', '2005-11-15', 'peter@gmail.com');

-- 14. Insert sample teachers
INSERT INTO Teachers
(first_name, last_name, subject, email)
VALUES
('James', 'Mwangi', 'Mathematics', 'james@school.com'),
('Grace', 'Achieng', 'English', 'grace@school.com');

-- 15. Insert sample courses
INSERT INTO Courses
(course_name, course_code, teacher_id)
VALUES
('Mathematics', 'MATH101', 1),
('English Language', 'ENG101', 2);

-- 16. Insert sample enrollments
INSERT INTO Enrollments
(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-01-10'),
(2, 2, '2026-01-11'),
(3, 1, '2026-01-12');

-- 17. View all students
SELECT * FROM Students;

-- 18. View all teachers
SELECT * FROM Teachers;

-- 19. View all courses
SELECT * FROM Courses;

-- 20. View all enrollments
SELECT * FROM Enrollments;

-- ==========================================
-- END OF WEEK 1 ASSIGNMENT
-- ==========================================
