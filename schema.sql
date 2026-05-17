-- =========================================================================
-- 1. DATABASE & TABLE CREATION
-- =========================================================================
CREATE DATABASE UniversityDB;
USE UniversityDB;

-- Create Departments Table (Master Data)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL UNIQUE
);

-- Create Students Table with Relational Foreign Key & Data Constraints
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dept_id INT,
    cgpa DECIMAL(4,2) NOT NULL,
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    CONSTRAINT chk_cgpa CHECK (cgpa >= 0.00 AND cgpa <= 10.00),
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id) ON DELETE SET NULL
);

-- =========================================================================
-- 2. SEED DATA (Populating Data Arrays)
-- =========================================================================
INSERT INTO Departments (dept_name) VALUES ('Computer Science'), ('Electronics'), ('Mechanical');

INSERT INTO Students (student_id, name, dept_id, cgpa) VALUES 
(11, 'Alfred Joseph', 1, 9.28),
(12, 'Arjun Biju', 1, 8.50),
(13, 'Jane Doe', 2, 7.80),
(14, 'Bob Smith', 3, 6.90);

-- =========================================================================
-- 3. ADVANCED ANALYST QUERIES (Demonstrating CRUD & Joins)
-- =========================================================================

-- Query 1: Fetch complete student roster with their matching department names (INNER JOIN)
SELECT s.student_id, s.name, d.dept_name, s.cgpa 
FROM Students s
INNER JOIN Departments d ON s.dept_id = d.dept_id;

-- Query 2: High Performance Aggregate - Find average CGPA per department
SELECT d.dept_name, ROUND(AVG(s.cgpa), 2) AS average_cgpa
FROM Students s
JOIN Departments d ON s.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING AVG(s.cgpa) >= 7.50;

-- Query 3: Search Operation - Find a specific student by ID matching program variables
SELECT * FROM Students WHERE student_id = 11;

-- Query 4: Data Mutation Update - Revise CGPA based on academic updates
UPDATE Students SET cgpa = 9.45 WHERE student_id = 11;

-- Query 5: Safe Record Purge - Remove a specific entry out of relational rows
DELETE FROM Students WHERE student_id = 14;
