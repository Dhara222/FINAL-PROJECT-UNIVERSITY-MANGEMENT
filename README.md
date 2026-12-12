<div align="center">

<img src="https://readme-typing-svg.demolab.com?font=Arial+Black&weight=900&size=48&duration=2500&pause=700&color=FF00FF&center=true&vCenter=true&width=1000&height=100&lines=UNIVERSITY+MANAGEMENT+SYSTEM" 
alt="UNIVERSITY MANAGEMENT SYSTEM" />

<h2>SQL DATABASE MANAGEMENT PROJECT</h2>

<h3>Developed Using MySQL Workbench 8.0</h3>

</div>

---
🎯 Objectives

- 🗄️ Manage university data efficiently using MySQL.
- 👨‍🎓 Maintain student and instructor records.
- 📚 Organize courses and departments.
- 🔗 Establish relationships using Primary and Foreign Keys.
- ⚙️ Perform CRUD operations.
- 📊 Analyze data using SQL queries, JOINs, and aggregate functions.
- ✅ Maintain data accuracy and consistency.

---
🌐 Project Overview

The University Management System is a MySQL-based database project designed to manage university information efficiently.

It maintains student, instructor, department, course, and enrollment records using relational database concepts and SQL queries.

---
🗂️ Database Structure

Database Name: "UniversityCourseManagment"

Table Name| Columns
Departments| DepartmentID, DepartmentName
Students| StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate
Courses| CourseID, CourseName, DepartmentID, Credits
Instructors| InstructorID, FirstName, LastName, Email, DepartmentID, Salary
Enrollments| EnrollmentID, StudentID, CourseID, EnrollmentDate
---

🔗 Relationships

- Departments → Courses
- Departments → Instructors
- Students → Enrollments
- Courses → Enrollments

---
## 🚀 Project Workflow

---

```mermaid
flowchart TD
    A([START]) --> B[Create Database]
    B --> C[Create Tables]
    C --> D[Insert Sample Data]
    D --> E[Perform CRUD Operations]
    E --> F[Execute SQL Queries]
    F --> G[Apply Joins and Subqueries]
    G --> H[Use Aggregate Functions]
    H --> I[Apply Window Functions and CASE]
    I --> J[Display Results]
    J --> K([END])

    style A fill:#16A34A,color:#FFFFFF
    style B fill:#2563EB,color:#FFFFFF
    style C fill:#2563EB,color:#FFFFFF
    style D fill:#2563EB,color:#FFFFFF
    style E fill:#9333EA,color:#FFFFFF
    style F fill:#9333EA,color:#FFFFFF
    style G fill:#EA580C,color:#FFFFFF
    style H fill:#EA580C,color:#FFFFFF
    style I fill:#EA580C,color:#FFFFFF
    style J fill:#0891B2,color:#FFFFFF
    style K fill:#DC2626,color:#FFFFFF
```
---
```mermaid
block-beta
  columns 1
  block:db["UNIVERSITY MANAGEMENT SYSTEM"]
    columns 2
    A["DATABASE CREATION"]
    B["TABLE CREATION"]
    C["DATA INSERTION"]
    D["CRUD OPERATIONS"]
    E["SQL QUERIES"]
    F["JOINS AND SUBQUERIES"]
    G["AGGREGATE FUNCTIONS"]
    H["WINDOW FUNCTIONS AND CASE"]
    I["FINAL RESULTS"]
  end
```
---

```mermaid
flowchart TD
    A["DATABASE CREATION<br/>Create UniversityCourseManagment database"]
    B["TABLE CREATION<br/>Create 5 tables: Students, Courses, Departments, Instructors, Enrollments"]
    C["DATA INSERTION<br/>Insert sample records into all tables"]
    D["CRUD OPERATIONS<br/>Insert, Retrieve, Update and Delete records"]
    E["SQL QUERIES<br/>Execute 16 SQL queries"]
    F["JOINS AND SUBQUERIES<br/>Combine and retrieve related data"]
    G["AGGREGATE FUNCTIONS<br/>Calculate COUNT, SUM, AVG, MAX and MIN"]
    H["ADVANCED SQL<br/>Apply Window Functions and CASE statements"]
    I["FINAL RESULTS<br/>Display and verify query outputs"]

    A --> B --> C --> D --> E --> F --> G --> H --> I

    style A fill:#1565C0,color:#fff
    style B fill:#1976D2,color:#fff
    style C fill:#00838F,color:#fff
    style D fill:#7B1FA2,color:#fff
    style E fill:#6A1B9A,color:#fff
    style F fill:#EF6C00,color:#fff
    style G fill:#F9A825,color:#000
    style H fill:#AD1457,color:#fff
    style I fill:#2E7D32,color:#fff
```

---

## 📸 Database Table Screenshots
---
### 1. Students Table
<img width="541" height="190" alt="student tableeeeeeee" src="https://github.com/user-attachments/assets/e36dbe6c-b2c5-4f58-ad45-5ac0419bfa71" />

---

### 2. Courses Table
<img width="526" height="115" alt="COURSE TABLE" src="https://github.com/user-attachments/assets/1f8f3f48-2099-452f-bf7e-0ec65de13b19" />

---

### 3. Instructors Table
<img width="513" height="117" alt="INSTRUCTORS TABLE" src="https://github.com/user-attachments/assets/5b8edaf3-53e9-4548-895e-74039f6ef4d8" />

---

### 4. Enrollments Table
<img width="535" height="113" alt="ENROLLMENT TABLE" src="https://github.com/user-attachments/assets/12d5a18e-4d6d-4b90-a863-aad7387bf467" />

---

### 5. Departments Table
<img width="534" height="105" alt="DEPARTMENT TABLE" src="https://github.com/user-attachments/assets/94954688-086a-4004-a61a-9a1f82bbb81e" />

---

## 💻 SQL Query Output Screenshots
---

### 1. CURD FUCNTION
<img width="532" height="207" alt="create (c)" src="https://github.com/user-attachments/assets/cc5d2b2d-f845-4e60-9f64-8a70ca7d9452" />

---
### 2. Aggregate Functions
<img width="532" height="115" alt="FUNCTIONS" src="https://github.com/user-attachments/assets/0cf60088-6558-4e1e-ae7b-c17428f1f623" />

---
### 3. INNER JOIN
<img width="551" height="136" alt="INNER JOIN" src="https://github.com/user-attachments/assets/c5fd85c4-ce92-4d25-921e-c318b2bb01d3" />

---
### 4. LEFT JOIN
<img width="533" height="125" alt="LEFT JOIN" src="https://github.com/user-attachments/assets/7b896df3-5f50-412b-a6e5-a6f8b4c2830c" />

---
### 5. CASE Statement
<img width="538" height="204" alt="CASE" src="https://github.com/user-attachments/assets/71286e23-bd64-423e-8f8e-971993713d30" />

---

🎓 Conclusion

The University Course Management System demonstrates how SQL can be used to design and manage a relational database for academic institutions.

Through this project, practical experience was gained in database design, data manipulation, relational joins, aggregate functions, subqueries, date operations, and advanced SQL techniques.

The project provides a foundation for understanding how structured database systems manage university-related information efficiently.

---

<div align="center">👩‍💻 AUTHOR
---
DHARA PADHARIYA

SQL Final Project

University Course Management System

Developed using MySQL 8.0

</div>
