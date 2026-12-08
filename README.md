# 🎓 Student Tracker Management System (SQL Project)

A comprehensive relational database project built in **MySQL** to manage student records, faculty assignments, course enrollments, attendance tracking, and academic grading. This repository demonstrates database schema design, CRUD operations, complex joins, aggregations, subqueries, date/string functions, and window functions.

---

## 🗄️ Database Schema & Architecture

The `student_tracker` database consists of **7 normalized tables** connected via Primary and Foreign Keys:

1. **`Departments`**: Stores academic department details (`department_id`, `department_name`).
2. **`Students`**: Stores student profiles, contact info, admission dates, and department links (`student_id`, `name`, `dob`, `gender`, `email`, `phone_number`, `address`, `admission_date`, `department_id`).
3. **`Faculty`**: Stores professor details, hire dates, and department links (`faculty_id`, `name`, `email`, `phone_number`, `department_id`, `hire_date`).
4. **`Courses`**: Stores course titles and assigned faculty (`course_id`, `course_name`, `faculty_id`).
5. **`Enrollments`**: Junction table managing many-to-many student-course relationships with a `UNIQUE` constraint to prevent duplicate enrollments (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`).
6. **`Attendance`**: Tracks daily student attendance per course using `ENUM('Present', 'Absent', 'Late')` (`attendance_id`, `student_id`, `course_id`, `attendance_date`, `status`).
7. **`Grades`**: Records numerical marks and letter grades per student and course (`grade_id`, `student_id`, `course_id`, `marks_obtained`, `grade`).

---

## ⚙️ Data Manipulation Operations (CRUD)

Before running analytical queries, the script performs standard data modifications:
* **INSERT**: Added a new student (`Frank Castle`) to the Computer Science department.
* **UPDATE**: Updated `Charlie Brown`'s address to `'New Address, Gotham'`.
* **DELETE**: Removed `Evan Wright` (`student_id = 5`) from the `Students` table.

---

## 📊 Query Analysis & Execution Outputs

Below is the breakdown of the SQL queries executed in **MySQL Workbench** along with their corresponding output screenshots.

### 1. Filter Students by Department
Retrieves all student records belonging to the `'Computer Science'` department using an `INNER JOIN`.
```sql
SELECT s.* FROM Students s 
JOIN Departments d ON s.department_id = d.department_id 
WHERE d.department_name = 'Computer Science';
```
**Output:**
![Computer Science Students](1.png)

---

### 2. Top 10 Students by Total Marks
Calculates the cumulative marks for each student across all enrolled courses and sorts them in descending order.
```sql
SELECT s.name, SUM(g.marks_obtained) AS total_marks 
FROM Students s 
JOIN Grades g ON s.student_id = g.student_id 
GROUP BY s.student_id, s.name 
ORDER BY total_marks DESC 
LIMIT 10;
```
**Output:**
![Top Students by Marks](2.png)

---

### 3. Students with Low Attendance (< 75%)
Uses conditional aggregation (`CASE WHEN`) to calculate attendance percentages and filters students below the 75% threshold using `HAVING`.
```sql
SELECT s.name, 
       (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(a.attendance_id)) * 100 AS attendance_percentage
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 75;
```
**Output:**
![Low Attendance Students](3.png)

---

### 4. Critical At-Risk Students (< 50% Attendance & < 40 Average Marks)
Identifies students who are struggling both in attendance and academic performance simultaneously.
```sql
SELECT s.name 
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
JOIN Grades g ON s.student_id = g.student_id 
GROUP BY s.student_id, s.name 
HAVING ((SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(a.attendance_id)) * 100 < 50) 
   AND AVG(g.marks_obtained) < 40;
```
**Output:**
![At-Risk Students](4.png)

---

### 5. High Performers or 100% Attendance Students
Uses `LEFT JOIN` and a `NOT IN` subquery to find students who either scored above 90 or have never missed/been late to a class.
```sql
SELECT DISTINCT s.name 
FROM Students s 
LEFT JOIN Grades g ON s.student_id = g.student_id 
LEFT JOIN Attendance a ON s.student_id = a.student_id 
WHERE g.marks_obtained > 90 
   OR (a.status = 'Present' AND a.student_id NOT IN 
   (SELECT student_id FROM Attendance WHERE status != 'Present'));
```
**Output:**
![High Performers](5.png)

---

### 6. Unassigned Faculty Members
Checks if any faculty members are currently not teaching any courses using `LEFT JOIN` and `IS NULL`. *(Returns empty set as all 3 faculty members have assigned courses).*
```sql
SELECT f.name FROM Faculty f 
LEFT JOIN Courses c ON f.faculty_id = c.faculty_id 
WHERE c.course_id IS NULL;
```
**Output:**
![Unassigned Faculty](6.png)

---

### 7. Alphabetical Student Directory
Lists all active students sorted alphabetically (`ASC`).
```sql
SELECT name FROM Students ORDER BY name ASC;
```
**Output:**
![Alphabetical Students](7.png)

---

### 8. Department-Wise Student Count
Counts the total number of students in each department, ensuring departments with zero students (`Physics`, `Arts`) are still displayed via `LEFT JOIN`.
```sql
SELECT d.department_name, COUNT(s.student_id) AS total_students 
FROM Departments d 
LEFT JOIN Students s ON d.department_id = s.department_id 
GROUP BY d.department_id, d.department_name;
```
**Output:**
![Department Student Count](8.png)

---

### 9. Course-Wise Average Marks
Calculates the mean score achieved by students in each graded course.
```sql
SELECT c.course_name, AVG(g.marks_obtained) AS average_marks 
FROM Courses c 
JOIN Grades g ON c.course_id = g.course_id 
GROUP BY c.course_id, c.course_name;
```
**Output:**
![Course Average Marks](9.png)

---

## 🧠 Additional SQL Concepts Covered in Script

Beyond the outputs shown above, `Practical exam sql.sql` includes advanced queries covering:
* **Subqueries & Set Operations**: Finding above-average scores, unassigned courses (`RIGHT JOIN`), and ungraded students (`UNION`).
* **Date & Time Functions**: Calculating faculty tenure (`TIMESTAMPDIFF`), student years since admission (`YEAR`), monthly attendance grouping (`MONTH`), and custom date formatting (`DATE_FORMAT`).
* **String & Null Handling**: Formatting names with `UPPER()`, `TRIM()`, and handling missing emails gracefully using `IFNULL()`.
* **Window Functions**: Ranking students using `RANK() OVER (...)`, calculating cumulative attendance percentages with `PARTITION BY`, and computing running enrollment totals.
* **Conditional Categorization**: Classifying student grades (`Excellent`, `Good`, `Needs Improvement`) and attendance regularity (`Regular`, `Irregular`, `Defaulter`) using `CASE` statements.

---

## 🚀 How to Run This Project

1. Clone or download this repository.
2. Ensure all output images (`1.png` through `9.png`) remain in the root directory alongside `README.md`.
3. Open **MySQL Workbench** (or any MySQL client).
4. Open and execute `Practical exam sql.sql` to create the `student_tracker` database, populate sample records, and run all analytical queries.
