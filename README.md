# Student Management System (RDBMS Mini Project)

## Overview
A beginner-friendly relational database project built with MySQL. It stores student,
department, course, and course-enrollment information and demonstrates how related
tables work together.

## Features
- Store student details and department information
- Maintain course details and credit values
- Record student course enrollment, semester, and marks
- Use primary keys and foreign keys to connect tables
- Prevent duplicate student emails and duplicate course enrollment per semester
- Demonstrate JOIN, LEFT JOIN, GROUP BY, AVG, COUNT, UPDATE, and DELETE queries

## Database tables
1. `departments` — department master data
2. `students` — student information
3. `courses` — course information
4. `enrollments` — links students and courses, with semester and marks

## Relationship overview
- One department can have many students.
- One department can offer many courses.
- One student can have many enrollments.
- One course can appear in many enrollments.
- `enrollments` resolves the many-to-many relationship between students and courses.

## ER diagram (Mermaid)
Paste this into a Mermaid-compatible Markdown viewer:

```mermaid
erDiagram
    DEPARTMENTS ||--o{ STUDENTS : has
    DEPARTMENTS ||--o{ COURSES : offers
    STUDENTS ||--o{ ENROLLMENTS : registers
    COURSES ||--o{ ENROLLMENTS : includes
    DEPARTMENTS {
        int department_id PK
        varchar department_name
    }
    STUDENTS {
        int student_id PK
        varchar full_name
        varchar email
        int department_id FK
    }
    COURSES {
        int course_id PK
        varchar course_code
        varchar course_name
        int department_id FK
    }
    ENROLLMENTS {
        int enrollment_id PK
        int student_id FK
        int course_id FK
        int semester
        decimal marks
    }
```

## Requirements
- MySQL 8.0 or later
- MySQL Workbench or another MySQL client

## How to run
1. Open MySQL Workbench.
2. Open `student_management.sql`.
3. Execute the script.
4. Run the sample SELECT queries at the bottom to view results.

## Concepts demonstrated
- DDL: `CREATE DATABASE`, `CREATE TABLE`
- DML: `INSERT`, `UPDATE`, `DELETE`
- Constraints: `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `NOT NULL`
- Queries: `SELECT`, `JOIN`, `LEFT JOIN`, `GROUP BY`, `AVG`, `COUNT`, `ORDER BY`

## Notes
The records in this project are fictional sample data. Replace them with your own
test data if needed. Review and understand the SQL before presenting or submitting it.
Add your own explanation, screenshots of queries you run, and any changes you make.
