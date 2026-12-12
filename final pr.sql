CREATE DATABASE UniversityCourseManagment;

USE UniversityCourseManagment;

CREATE TABLE IF NOT EXISTS Students 
    (StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE NOT NULL);

desc students;

CREATE TABLE IF NOT EXISTS Courses 
    (CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
	DepartmentID INT,
    Credits INT NOT NULL,
    FOREIGN KEY (DepartmentID)
		REFERENCES
Departments(DepartmentID));
   
    
desc Courses;

CREATE TABLE IF NOT EXISTS Instructors 
    (InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
	DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID)
		REFERENCES
Departments(DepartmentID));
 
desc Instructors;

CREATE TABLE IF NOT EXISTS Enrollments 
    (EnrollmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),
	FOREIGN KEY (CourseID)
        REFERENCES Courses(CourseID));

desc Enrollments;

CREATE TABLE IF NOT EXISTS Departments 
    (DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL);

desc Departments;

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES

(1, 'Dhara', 'Patel', 'dhara.patel@gmail.com', '2003-01-15', '2020-08-01'),
(2, 'Aary', 'Zala', 'aary.zala@gmail.com', '2003-05-25', '2021-08-01'),
(3, 'Khushi', 'Zala', 'khushi.zala@gmail.com', '2004-03-12', '2022-08-01'),
(4, 'Mitul', 'Shah', 'mitul.shah@gmail.com', '2003-07-19', '2023-01-15'),
(5, 'Smith', 'Patel', 'smith.patel@gmail.com', '2004-11-10', '2024-06-01'),
(6, 'Parth', 'Shah', 'parth.shah@gmail.com', '2003-02-20', '2025-01-10'),
(7, 'Purva', 'Khatri', 'purva.khatri@gmail.com', '2004-09-05', '2026-01-15'),
(8, 'Piyu', 'Nayak', 'piyu.nayak@gmail.com', '2003-12-17', '2019-08-01'),
(9, 'Mitiksha', 'Jain', 'mitiksha.jain@gmail.com', '2004-04-22', '2022-12-11'),
(10, 'Mokshika', 'Jatt', 'mokshika.jatt@gmail.com', '2004-06-14', '2023-08-01'),
(11, 'jay', 'Desai', 'jay.desai@gmail.com', '2005-04-22', '2022-12-11'),
(12, 'preety', 'modi', 'preety.modi@gmail.com', '2003-06-14', '2023-08-01');

SELECT * FROM Students;

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

SELECT * FROM Departments;

INSERT INTO Instructors
(InstructorID, FirstName, LastName, DepartmentID, Salary)
VALUES
(1, 'Meet', 'shah', 65000, 1),
(2, 'sneha', 'mehta', 75000, 1),
(3, 'Raj', 'desai', 55000, 2),
(4, 'riya', 'zala', 80000, 1),
(5, 'Smith', 'nayal', 60000, 2);

select * from Instructors;

INSERT INTO Courses
(CourseID, CourseName, Credits, DepartmentID, InstructorID)
VALUES
(101, 'Introduction to SQL', 4, 1, 1),
(102, 'Data Structures', 3, 1, 2),
(103, 'Python Programming', 4, 1, 3),
(104, 'Mathematics', 3, 2, 4),
(105, 'Statistics', 4, 2, 5);

select * from Courses;

INSERT INTO Enrollments
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');

select * from Enrollments;

show tables;

INSERT INTO Students
VALUES (13, 'Shayam', 'mirani', 'shayam@gmail.com',
'2005-05-10', '2024-08-01');

SELECT * FROM Students;

UPDATE Students
SET Email = 'Shayam.mirani@gmail.com'
WHERE StudentID = 13;

SELECT * FROM Students
where StudentID = 13;

DELETE FROM Students
WHERE StudentID = 13;

SELECT * FROM Students;

SELECT StudentID, FirstName
FROM Students;

SELECT * FROM Students
WHERE Enrollmentdate > '2022-12-31';

SELECT 
    Courses.CourseID,
    Courses.CourseName,
    Departments.DepartmentName
FROM Courses
INNER JOIN Departments
ON Courses.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT
    c.CourseID,
    c.CourseName,
    COUNT(e.StudentID) AS TotalStudents
FROM Courses c
INNER JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentID = e.StudentID
INNER JOIN Courses c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN
('Introduction to SQL', 'Data Structures');

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

Select SUM(Credits) AS TotalCredits
from Courses;

Select MAX(Credits) AS HighCRedits
from Courses;

select MIN(Credits) AS Lowcredits
from Courses;
 
 SELECT
    SUM(Credits) AS TotalCredits,
    AVG(Credits) AS AverageCredits,
    MAX(Credits) AS HighestCredits,
    MIN(Credits) AS LowestCredits,
    COUNT(*) AS TotalCourses
FROM Courses;

SELECT
    MAX(i.Salary) AS MaximumSalary
FROM Instructors i
INNER JOIN Departments d
ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

SELECT
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c
    ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e
    ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;

SELECT
    StudentID,
    FirstName,
    LastName
FROM Students
WHERE StudentID IN
(
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN
    (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

SELECT
    StudentID,
    FirstName,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;


SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentID
    ) AS RunningTotal
FROM Enrollments;

SELECT
    StudentID,
    FirstName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Students;