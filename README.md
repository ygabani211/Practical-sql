<div align="center">

# 🎓 Student Tracker Management System
### 📚 MySQL Database Project | Student • Faculty • Courses • Attendance • Grades

<p>
  <img src="https://img.shields.io/badge/SQL-Database%20Project-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="SQL Database Project" />
  <img src="https://img.shields.io/badge/MySQL-Workbench-00758F?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL Workbench" />
  <img src="https://img.shields.io/badge/Queries-30-success?style=for-the-badge" alt="30 SQL Queries" />
  <img src="https://img.shields.io/badge/Tables-7-blueviolet?style=for-the-badge" alt="7 Tables" />
</p>

**A practical relational database project for organizing and analyzing academic information.**

</div>

---

## ✨ Project Overview

The **Student Tracker Management System** is a MySQL-based relational database designed to manage student profiles, departments, faculty members, courses, enrollments, attendance, and academic grades in one structured system.

This project demonstrates essential and intermediate SQL concepts through real-world academic data, including database relationships, CRUD operations, joins, aggregate functions, subqueries, date and string functions, conditional logic, and window functions.

> 🎯 **Project Goal:** Build a well-structured student management database and use SQL queries to retrieve meaningful academic insights.

## 🚀 Project Highlights

| Feature | Details |
|:--|:--|
| 🗃️ Database | `student_tracker` |
| 🧱 Database tables | **7 relational tables** |
| 🧪 SQL analysis | **30 practical query examples** |
| 🔄 Data operations | INSERT, UPDATE, DELETE |
| 🔗 Relationships | Primary Keys, Foreign Keys, JOINs |
| 📊 Analytics | Aggregations, subqueries, CASE statements |
| 🪟 Advanced SQL | RANK(), PARTITION BY, running totals |
| 🖥️ SQL environment | MySQL Workbench |
| 🖼️ Query evidence | 30 output screenshots (`1.png`–`30.png`) |

## 🧭 Table of Contents

- [🗺️ Project Roadmap](#️-project-roadmap)
- [🗄️ Database Schema & Architecture](#️-database-schema--architecture)
- [🧩 Entity Relationship (ER) Diagram](#-entity-relationship-er-diagram)
- [⚙️ Data Manipulation Operations (CRUD)](#️-data-manipulation-operations-crud)
- [📊 Query Analysis & Execution Outputs](#-query-analysis--execution-outputs)
- [🚀 How to Run This Project](#-how-to-run-this-project)
- [🧑‍💻 Author](#-author)

---

---

## 🗺️ Project Roadmap

The roadmap below shows the logical workflow for building, running, and validating the **Student Tracker Management System**. It follows the database structure and SQL topics documented in this project.

```mermaid
flowchart TD
    A[Understand academic requirements] --> B[Design the relational database]
    B --> C[Create the student_tracker database]
    C --> D[Build 7 tables with keys and constraints]
    D --> E[Insert sample academic records]
    E --> F[Perform CRUD operations]
    F --> G[Write filtering sorting and JOIN queries]
    G --> H[Apply GROUP BY HAVING and subqueries]
    H --> I[Use date string and CASE functions]
    I --> J[Apply window functions and ranking]
    J --> K[Run and verify all 30 SQL queries]
    K --> L[Capture and organize query output screenshots]
```

### 📌 Roadmap Milestones

| Step | Development Stage | What is covered |
|:--:|:--|:--|
| 1 | 🧠 Requirement Analysis | Identify student, department, faculty, course, attendance, and grade data |
| 2 | 🏗️ Database Design | Plan 7 related tables and their Primary Key / Foreign Key relationships |
| 3 | 🧱 Table Creation | Create the schema and apply the documented constraints, including the enrollment uniqueness rule and attendance status values |
| 4 | 🧾 Sample Data | Add the academic records used by the practical SQL queries |
| 5 | 🔄 CRUD Operations | Practice `INSERT`, `UPDATE`, and `DELETE` |
| 6 | 🔍 SQL Querying | Work with `SELECT`, filtering, sorting, joins, grouping, and subqueries |
| 7 | 📊 Data Analysis | Calculate marks, attendance percentages, department counts, and course summaries |
| 8 | 🚀 Advanced SQL | Use `CASE`, date/string functions, `RANK()`, and `PARTITION BY` window calculations |
| 9 | ✅ Testing & Documentation | Execute the 30 queries and keep their output screenshots with the README |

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

## 🧩 Entity Relationship (ER) Diagram

This ER diagram maps the **7 tables** and the relationships described in the project documentation. `PK` means Primary Key and `FK` means Foreign Key. The word `attribute` is used as a generic field label because exact SQL column data types are not specified in this documentation.

```mermaid
erDiagram
    DEPARTMENTS ||--o{ STUDENTS : has
    DEPARTMENTS ||--o{ FACULTY : has
    FACULTY o|--o{ COURSES : teaches
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : includes
    STUDENTS ||--o{ ATTENDANCE : has
    COURSES ||--o{ ATTENDANCE : records
    STUDENTS ||--o{ GRADES : receives
    COURSES ||--o{ GRADES : contains

    DEPARTMENTS {
        attribute department_id PK
        attribute department_name
    }
    STUDENTS {
        attribute student_id PK
        attribute name
        attribute dob
        attribute gender
        attribute email
        attribute phone_number
        attribute address
        attribute admission_date
        attribute department_id FK
    }
    FACULTY {
        attribute faculty_id PK
        attribute name
        attribute email
        attribute phone_number
        attribute department_id FK
        attribute hire_date
    }
    COURSES {
        attribute course_id PK
        attribute course_name
        attribute faculty_id FK
    }
    ENROLLMENTS {
        attribute enrollment_id PK
        attribute student_id FK
        attribute course_id FK
        attribute enrollment_date
    }
    ATTENDANCE {
        attribute attendance_id PK
        attribute student_id FK
        attribute course_id FK
        attribute attendance_date
        attribute status
    }
    GRADES {
        attribute grade_id PK
        attribute student_id FK
        attribute course_id FK
        attribute marks_obtained
        attribute grade
    }
```

### 🔗 Relationship Guide

- **Departments → Students:** One department can be linked to multiple students.
- **Departments → Faculty:** One department can be linked to multiple faculty members.
- **Faculty → Courses:** A faculty member can teach multiple courses. A course may have no faculty assigned, as reflected by the unassigned-courses query.
- **Students ↔ Courses:** This many-to-many relationship is handled through the `Enrollments` junction table. The project documentation notes a `UNIQUE` constraint to prevent duplicate student-course enrollments.
- **Students + Courses → Attendance:** Attendance records connect a student with a course and store the date and status (`Present`, `Absent`, or `Late`).
- **Students + Courses → Grades:** Grade records connect a student with a course and store marks and a letter grade.

> 💡 **GitHub Tip:** The roadmap and ER diagram use Mermaid. GitHub can render Mermaid diagrams directly from fenced `mermaid` code blocks in Markdown files. See the [GitHub diagram documentation](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams).

---

## ⚙️ Data Manipulation Operations (CRUD)

Before running analytical queries, the script performs standard data modifications:
* **INSERT**: Added a new student (`Frank Castle`) to the Computer Science department.
* **UPDATE**: Updated `Charlie Brown`'s address to `'New Address, Gotham'`.
* **DELETE**: Removed `Evan Wright` (`student_id = 5`) from the `Students` table.

---

## 📊 Query Analysis & Execution Outputs

Below is the complete breakdown of the SQL queries executed in **MySQL Workbench** along with their corresponding output screenshots.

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

### 10. Overall Average Attendance Percentage
Calculates the overall average attendance percentage across all students using a subquery.
```sql
SELECT AVG(att_percent) AS overall_avg_attendance FROM (
    SELECT (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS att_percent 
    FROM Attendance GROUP BY student_id
) AS subquery;
```
**Output:**
![Overall Average Attendance](10.png)

---

### 11. Highest & Lowest Marks Per Course
Finds the maximum (`MAX`) and minimum (`MIN`) marks scored in each course.
```sql
SELECT c.course_name, MAX(g.marks_obtained) AS highest_marks, MIN(g.marks_obtained) AS lowest_marks 
FROM Courses c 
JOIN Grades g ON c.course_id = g.course_id 
GROUP BY c.course_id, c.course_name;
```
**Output:**
![Highest and Lowest Marks](11.png)

---

### 12. Department-Wise Student Count Summary
Displays the exact count of enrolled students for every department including departments with 0 students.
```sql
SELECT d.department_name, COUNT(s.student_id) AS student_count 
FROM Departments d 
LEFT JOIN Students s ON d.department_id = s.department_id 
GROUP BY d.department_id, d.department_name;
```
**Output:**
![Department Student Summary](12.png)

---

### 13. Student & Department Mapping (`INNER JOIN`)
Maps each active student to their respective academic department.
```sql
SELECT s.name AS student_name, d.department_name 
FROM Students s 
INNER JOIN Departments d ON s.department_id = d.department_id;
```
**Output:**
![Student Department Mapping](13.png)

---

### 14. Students Not Enrolled in Any Course
Identifies newly added or un-enrolled students (`Frank Castle`) using a `LEFT JOIN` and checking for `NULL` enrollment IDs.
```sql
SELECT s.name 
FROM Students s 
LEFT JOIN Enrollments e ON s.student_id = e.student_id 
WHERE e.enrollment_id IS NULL;
```
**Output:**
![Unenrolled Students](14.png)

---

### 15. Unassigned Courses (`RIGHT JOIN`)
Finds courses that currently do not have any faculty member assigned to teach them.
```sql
SELECT c.course_name 
FROM Faculty f 
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id 
WHERE f.faculty_id IS NULL;
```
**Output:**
![Unassigned Courses](15.png)

---

### 16. Students Without Grades (`UNION` Simulation of Full Outer Join)
Lists students who have not yet received any grade records in the `Grades` table.
```sql
SELECT s.name FROM Students s 
LEFT JOIN Grades g ON s.student_id = g.student_id 
WHERE g.grade_id IS NULL
UNION
SELECT s.name FROM Students s 
RIGHT JOIN Grades g ON s.student_id = g.student_id 
WHERE g.grade_id IS NULL;
```
**Output:**
![Ungraded Students](16.png)

---

### 17. Above-Average Performing Students (Subquery)
Retrieves student IDs and marks where the score exceeds the overall average marks across all exams.
```sql
SELECT student_id, marks_obtained 
FROM Grades 
WHERE marks_obtained > (SELECT AVG(marks_obtained) FROM Grades);
```
**Output:**
![Above Average Marks](17.png)

---

### 18. Courses Taught by Senior Faculty ($\ge 5$ Years Experience)
Uses `TIMESTAMPDIFF` to filter courses taught by faculty members hired at least 5 years ago.
```sql
SELECT c.course_name 
FROM Courses c 
JOIN Faculty f ON c.faculty_id = f.faculty_id 
WHERE TIMESTAMPDIFF(YEAR, f.hire_date, CURDATE()) >= 5;
```
**Output:**
![Senior Faculty Courses](18.png)

---

### 19. Frequent Absentees ($> 10$ Absences)
Checks for students with more than 10 recorded absences using `HAVING COUNT(...) > 10`. *(Returns an empty set as no student exceeds 10 absences in the sample dataset).*
```sql
SELECT s.name 
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
WHERE a.status = 'Absent' 
GROUP BY s.student_id, s.name 
HAVING COUNT(a.attendance_id) > 10;
```
**Output:**
![Frequent Absentees](19.png)

---

### 20. Monthly Attendance Record Summary
Groups total attendance logs by month using the `MONTH()` date function.
```sql
SELECT MONTH(attendance_date) AS month, COUNT(*) AS total_records 
FROM Attendance 
GROUP BY MONTH(attendance_date);
```
**Output:**
![Monthly Attendance Summary](20.png)

---

### 21. Student Tenure Since Admission
Calculates the number of years elapsed since each student's admission date using `YEAR(CURDATE())`.
```sql
SELECT name, YEAR(CURDATE()) - YEAR(admission_date) AS years_since_admission 
FROM Students;
```
**Output:**
![Years Since Admission](21.png)

---

### 22. Custom Attendance Date Formatting
Formats raw SQL dates into `DD-MM-YYYY` format using `DATE_FORMAT()`.
```sql
SELECT attendance_id, DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date 
FROM Attendance;
```
**Output:**
![Formatted Attendance Dates](22.png)

---

### 23. Uppercase Faculty Directory
Converts all faculty names to uppercase using the `UPPER()` string function.
```sql
SELECT UPPER(name) AS uppercase_name FROM Faculty;
```
**Output:**
![Uppercase Faculty Names](23.png)

---

### 24. Sanitized Student Names (`TRIM`)
Removes leading and trailing whitespace from student names using `TRIM()`.
```sql
SELECT TRIM(name) AS trimmed_name FROM Students;
```
**Output:**
![Trimmed Student Names](24.png)

---

### 25. Null Email Handling (`IFNULL`)
Replaces `NULL` values in the `email` column with a fallback message (`'Email Not Provided'`).
```sql
SELECT name, IFNULL(email, 'Email Not Provided') AS email_status FROM Students;
```
**Output:**
![Email Status Handling](25.png)

---

### 26. Student Ranking by Total Marks (`RANK()` Window Function)
Ranks students based on their cumulative marks in descending order using `RANK() OVER (...)`.
```sql
SELECT student_id, SUM(marks_obtained) AS total_marks,
       RANK() OVER (ORDER BY SUM(marks_obtained) DESC) AS student_rank
FROM Grades 
GROUP BY student_id;
```
**Output:**
![Student Rank Window Function](26.png)

---

### 27. Cumulative Attendance Percentage Per Course (`PARTITION BY`)
Calculates the running cumulative attendance percentage over time for each course using `OVER (PARTITION BY course_id ORDER BY attendance_date)`.
```sql
SELECT course_id, attendance_date,
       (COUNT(CASE WHEN status = 'Present' THEN 1 END) 
       OVER (PARTITION BY course_id ORDER BY attendance_date) / 
        COUNT(*) OVER (PARTITION BY course_id ORDER BY attendance_date)) * 100 AS cumulative_attendance_percent
FROM Attendance;
```
**Output:**
![Cumulative Attendance Percentage](27.png)

---

### 28. Running Enrollment Total by Month
Computes monthly enrollment counts alongside a cumulative running total across months using a window sum.
```sql
SELECT MONTH(enrollment_date) AS month, COUNT(*) AS enrolled_count,
       SUM(COUNT(*)) OVER (ORDER BY MONTH(enrollment_date)) AS running_total
FROM Enrollments 
GROUP BY MONTH(enrollment_date);
```
**Output:**
![Running Enrollment Total](28.png)

---

### 29. Performance Level Classification (`CASE` Statement)
Categorizes individual grade records into `'Excellent'`, `'Good'`, or `'Needs Improvement'` based on `marks_obtained`.
```sql
SELECT student_id, marks_obtained,
       CASE 
           WHEN marks_obtained > 90 THEN 'Excellent'
           WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance_level
FROM Grades;
```
**Output:**
![Performance Level Classification](29.png)

---

### 30. Attendance Category Classification (`CASE` Statement)
Calculates each student's attendance percentage and classifies them as `'Regular'`, `'Irregular'`, or `'Defaulter'`.
```sql
SELECT student_id,
       (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS attendance_percent,
       CASE 
           WHEN (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 > 80 THEN 'Regular'
           WHEN (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 BETWEEN 50 AND 80 THEN 'Irregular'
           ELSE 'Defaulter'
       END AS attendance_category
FROM Attendance 
GROUP BY student_id;
```
**Output:**
![Attendance Category Classification](30.png)

---

---

## 🚀 How to Run This Project

1. **Clone or download** this repository to your computer.
2. Keep all output screenshots (`1.png` through `30.png`) in the same root folder as `README.md`.
3. Open **MySQL Workbench** and connect to your MySQL server.
4. Open `Practical exam sql.sql` in MySQL Workbench.
5. Execute the SQL script to create the `student_tracker` database, insert sample records, and run the analytical queries.
6. Review the query results and compare them with the screenshots included in this repository.

---

## 🧑‍💻 Author

<div align="center">

### 💙 Created & Developed by **Yug Gabani**

*This Student Tracker Management System SQL project was created by Yug Gabani with dedication and a passion for learning database management and SQL.*

**Thank you for visiting this project!** ⭐

</div>
