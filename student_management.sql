CREATE DATABASE StudentManagement;
USE StudentManagement;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1,'Rahul Sharma','rahul@email.com','CSE'),
(2,'Priya Singh','priya@email.com','CSE'),
(3,'Amit Kumar','amit@email.com','IT');

INSERT INTO Courses VALUES
(101,'Database Management',4),
(102,'Python Programming',3),
(103,'Data Structures',4);

INSERT INTO Enrollments VALUES
(1,1,101,'A'),
(2,2,102,'A+'),
(3,3,103,'B+');

SELECT s.name, c.course_name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;
