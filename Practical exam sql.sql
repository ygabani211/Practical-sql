CREATE DATABASE student_tracker;
USE student_tracker;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender ENUM('Male', 'Female', 'Other'),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address TEXT,
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT,
    hire_date DATE,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE KEY unique_enrollment (student_id, course_id) 
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status ENUM('Present', 'Absent', 'Late'),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks_obtained DECIMAL(5,2),
    grade VARCHAR(5),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Departments (department_name) VALUES
 ('Computer Science'), ('Mathematics'), ('Physics'), ('Arts');

INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id) VALUES 
('Alice Smith', '2002-05-14', 'Female', 'alice@email.com', '1234567890', '123 Main St', '2022-08-01', 1),
('Bob Jones', '2001-11-20', 'Male', NULL, '0987654321', '456 Oak St', '2021-08-01', 1),
('Charlie Brown', '2003-02-10', 'Male', 'charlie@email.com', '5555555555', '789 Pine St', '2023-01-15', 2),
('Diana Prince', '2002-09-05', 'Female', 'diana@email.com', '4444444444', '321 Elm St', '2022-08-01', 1),
('Evan Wright', '2000-12-12', 'Male', 'evan@email.com', '3333333333', '654 Maple St', '2020-08-01', 3);

INSERT INTO Faculty (name, email, phone_number, department_id, hire_date) VALUES 
('Dr. Smith', 'smith@univ.edu', '1112223333', 1, '2015-06-01'), 
('Prof. Johnson', 'johnson@univ.edu', '2223334444', 2, '2021-01-15'),
('Dr. Lee', 'lee@univ.edu', '3334445555', 1, '2018-09-10');

INSERT INTO Courses (course_name, faculty_id) VALUES 
('Database Systems', 1),
('Calculus I', 2),
('Data Structures', 3),
('Unassigned Course', NULL);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES 
(1, 1, '2023-01-10'), (1, 2, '2023-01-10'), 
(2, 1, '2023-01-11'), (2, 3, '2023-01-11'),
(3, 2, '2023-01-12'),
(4, 1, '2023-02-01'), (4, 3, '2023-02-01');

INSERT INTO Attendance (student_id, course_id, attendance_date, status) VALUES 
(1, 1, '2023-10-01', 'Present'), (1, 1, '2023-10-02', 'Absent'), (1, 1, '2023-10-03', 'Present'),
(2, 1, '2023-10-01', 'Present'), (2, 1, '2023-10-02', 'Present'), (2, 1, '2023-10-03', 'Present'),
(4, 1, '2023-10-01', 'Absent'), (4, 1, '2023-10-02', 'Absent'), (4, 1, '2023-10-03', 'Absent'), 
(1, 2, '2023-10-01', 'Present'), (3, 2, '2023-10-01', 'Late');

INSERT INTO Grades (student_id, course_id, marks_obtained, grade) VALUES 
(1, 1, 95.50, 'A'), (1, 2, 88.00, 'B'),
(2, 1, 85.00, 'B'), (2, 3, 92.00, 'A'),
(3, 2, 78.50, 'C'),
(4, 1, 35.00, 'F'); 

INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id) 
VALUES ('Frank Castle', '2002-01-01', 'Male', 'frank@email.com', '9998887777', '999 Punisher Rd', '2023-08-01', 1);

UPDATE Students SET address = 'New Address, Gotham' WHERE student_id = 3;

DELETE FROM Students WHERE student_id = 5;

SELECT s.* FROM Students s 
JOIN Departments d ON s.department_id = d.department_id 
WHERE d.department_name = 'Computer Science';

SELECT s.name, SUM(g.marks_obtained) AS total_marks 
FROM Students s 
JOIN Grades g ON s.student_id = g.student_id 
GROUP BY s.student_id, s.name 
ORDER BY total_marks DESC 
LIMIT 10;

SELECT s.name, 
       (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(a.attendance_id)) * 100 AS attendance_percentage
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 75;

SELECT s.name 
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
JOIN Grades g ON s.student_id = g.student_id 
GROUP BY s.student_id, s.name 
HAVING ((SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(a.attendance_id)) * 100 < 50) 
   AND AVG(g.marks_obtained) < 40;

SELECT DISTINCT s.name 
FROM Students s 
LEFT JOIN Grades g ON s.student_id = g.student_id 
LEFT JOIN Attendance a ON s.student_id = a.student_id 
WHERE g.marks_obtained > 90 
   OR (a.status = 'Present' AND a.student_id NOT IN 
   (SELECT student_id
    FROM Attendance 
    WHERE status != 'Present')
    );

SELECT f.name FROM Faculty f 
LEFT JOIN Courses c 
ON f.faculty_id = c.faculty_id 
WHERE c.course_id IS NULL;

SELECT name FROM Students ORDER BY name ASC;

SELECT d.department_name, COUNT(s.student_id) AS total_students 
FROM Departments d 
LEFT JOIN Students s ON d.department_id = s.department_id 
GROUP BY d.department_id, d.department_name;

SELECT c.course_name, AVG(g.marks_obtained) AS average_marks 
FROM Courses c 
JOIN Grades g ON c.course_id = g.course_id 
GROUP BY c.course_id, c.course_name;

SELECT AVG(att_percent) AS overall_avg_attendance FROM (
    SELECT (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS att_percent 
    FROM Attendance GROUP BY student_id)AS subquery;

SELECT c.course_name, MAX(g.marks_obtained) AS highest_marks, MIN(g.marks_obtained) AS lowest_marks 
FROM Courses c 
JOIN Grades g ON c.course_id = g.course_id 
GROUP BY c.course_id, c.course_name;

SELECT d.department_name, COUNT(s.student_id) AS student_count 
FROM Departments d 
LEFT JOIN Students s ON d.department_id = s.department_id 
GROUP BY d.department_id, d.department_name;

SELECT s.name AS student_name, d.department_name 
FROM Students s 
INNER JOIN Departments d ON s.department_id = d.department_id;

SELECT s.name 
FROM Students s 
LEFT JOIN Enrollments e ON s.student_id = e.student_id 
WHERE e.enrollment_id IS NULL;

SELECT c.course_name 
FROM Faculty f 
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id 
WHERE f.faculty_id IS NULL;

SELECT s.name FROM Students s 
LEFT JOIN Grades g 
ON s.student_id = g.student_id 
WHERE g.grade_id IS NULL
UNION
SELECT s.name FROM Students s 
RIGHT JOIN Grades g ON s.student_id = g.student_id 
WHERE g.grade_id IS NULL;

SELECT student_id, marks_obtained 
FROM Grades 
WHERE marks_obtained > (SELECT AVG(marks_obtained) FROM Grades);

SELECT c.course_name 
FROM Courses c 
JOIN Faculty f ON c.faculty_id = f.faculty_id 
WHERE TIMESTAMPDIFF(YEAR, f.hire_date, CURDATE()) >= 5;

SELECT s.name 
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
WHERE a.status = 'Absent' 
GROUP BY s.student_id, s.name 
HAVING COUNT(a.attendance_id) > 10;

SELECT MONTH(attendance_date) AS month, COUNT(*) AS total_records 
FROM Attendance 
GROUP BY MONTH(attendance_date);

SELECT name, YEAR(CURDATE()) - YEAR(admission_date) AS years_since_admission 
FROM Students;

SELECT attendance_id, DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date 
FROM Attendance;

SELECT UPPER(name) AS uppercase_name FROM Faculty;

SELECT TRIM(name) AS trimmed_name FROM Students;

SELECT name, IFNULL(email, 'Email Not Provided') AS email_status FROM Students;

SELECT student_id, SUM(marks_obtained) AS total_marks,
       RANK() OVER (ORDER BY SUM(marks_obtained) DESC) AS student_rank
FROM Grades 
GROUP BY student_id;

SELECT course_id, attendance_date,
       (COUNT(CASE WHEN status = 'Present' THEN 1 END) 
       OVER (PARTITION BY course_id ORDER BY attendance_date) / 
        COUNT(*) OVER (PARTITION BY course_id ORDER BY attendance_date)) * 100 AS cumulative_attendance_percent
FROM Attendance;

SELECT MONTH(enrollment_date) AS month, COUNT(*) AS enrolled_count,
       SUM(COUNT(*)) OVER (ORDER BY MONTH(enrollment_date)) AS running_total
FROM Enrollments 
GROUP BY MONTH(enrollment_date);

SELECT student_id, marks_obtained,
       CASE 
           WHEN marks_obtained > 90 THEN 'Excellent'
           WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance_level
FROM Grades;

SELECT student_id,
       (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS attendance_percent,
       CASE 
           WHEN (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 > 80 THEN 'Regular'
           WHEN (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 BETWEEN 50 AND 80 THEN 'Irregular'
           ELSE 'Defaulter'
       END AS attendance_category
FROM Attendance 
GROUP BY student_id;