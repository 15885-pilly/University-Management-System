 University Management System Database

 Overview

The University Management System Database is a relational database designed to support the management of academic and administrative activities within a university environment.

The system stores and manages information related to students, lecturers, departments, academic programs, courses, enrollments, semesters, and examination results.

This project was developed as a database administration and database design portfolio project to demonstrate practical skills in:

- Database Design
- Entity Relationship Modeling
- SQL Development
- Database Normalization
- Stored Procedures
- Triggers
- Views
- Backup and Recovery Planning

---

 Objectives

The main objectives of this project are:

- Manage student records efficiently
- Organize academic departments and programs
- Track course registrations and enrollments
- Record and manage student results
- Maintain data integrity using relational constraints
- Demonstrate professional database administration practices


System Features

 Student Management
- Student registration
- Student profile management
- Program assignment

Academic Management
- Faculty management
- Department management
- Program management
- Course management

Lecturer Management
- Lecturer records
- Department assignment
- Course allocation

Enrollment Management
- Course registration
- Semester-based enrollments

Results Management
- Examination results
- Grade recording
- Academic performance tracking

 Database Administration Features
- Primary Keys
- Foreign Keys
- Indexes
- Views
- Stored Procedures
- Triggers
- Backup Scripts


 Database Architecture

 Main Entities 
Faculty - Academic faculties within the university
Department - Departments under faculties
Program - Academic programs offered
Student - Student information 
Lecturer - Lecturer information 
Course - Course information 
Semester -Academic semesters 
Enrollment - Student course registrations 
Result - Student examination results 


## Entity Relationship Diagram (ERD)

The ERD is available in:


/ERD/university erd.png
```

This diagram illustrates all entities, attributes, primary keys, foreign keys, and relationships used in the database.



 Technologies Used

- MySQL
- SQL
- MySQL Workbench
- Git
- GitHub



 Database Design Principles

This project follows:

- Relational Database Design
- Third Normal Form (3NF)
- Referential Integrity
- Data Consistency
- Data Security Best Practices


 Installation

Step 1: Create Database

```sql
CREATE DATABASE university_management;
USE university_management;
```

 Step 2: Import Database Schema

```sql
SOURCE university_management.sql;
```

Or import using MySQL Workbench:

1. Open MySQL Workbench
2. Select Server → Data Import
3. Choose `university_management.sql`
4. Execute Import


 Sample Queries
 List All Students

```sql
SELECT * FROM student;
```
List Courses Offered by a Department

```sql
SELECT course_name
FROM course
WHERE department_id = 1;
```

View Student Results

```sql
SELECT
    s.registration_number,
    s.first_name,
    c.course_name,
    r.grade
FROM result r
JOIN enrollment e ON r.enrollment_id = e.enrollment_id
JOIN student s ON e.student_id = s.student_id
JOIN course c ON e.course_id = c.course_id;
```

Backup and Recovery

The project includes database backup planning and recovery procedures.

Example backup command:

```bash
mysqldump -u root -p university_management > university_backup.sql
```

Restore command:

```bash
mysql -u root -p university_management< university_backup.sql
```

 Future Improvements

Planned enhancements include:

- Hostel Management Module
- Fee Management System
- Attendance Tracking
- User Authentication
- Audit Logging
- Database Replication
- Cloud Database Deployment
- Performance Monitoring Dashboard


 Learning Outcomes

Through this project, the following database concepts were applied:

- ER Modeling
- Database Normalization
- SQL Programming
- Joins and Subqueries
- Stored Procedures
- Triggers
- Views
- Indexing
- Backup and Recovery

 Author

Developed by Pilly

Computer Science Student

Database Administration and Full-Stack Development Enthusiast

 License

This project is intended for educational, research, and portfolio purposes.