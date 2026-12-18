-- SQL Clause Tasks
-- Task 1: Display all department names without duplicates.
-- Task 2: Display all student records in ascending order of Age.
-- Task 3: Display student names and marks from highest marks to lowest marks.
-- Task 4: Display only the first three student records.
-- Task 5: Display the names of students who are older than 18.
-- Task 6: Count the number of students in each department.
-- Task 7: Display only departments that have more than one student.

CREATE DATABASE StudentDB;
CREATE TABLE Student (ID int,Name char(15),Age int,Department varchar(7),marks INT);
INSERT INTO Student VALUES(101,'Sugi',18,'AIML',91),(102,'Thanu',18,'AIDS',99),(103,'Preethi',24,'IT',93),(104,'Abi',21,'CSE',85),(105,'Rithu',18,'AIML',90),(106,'Sans',18,'ECE',96);
SELECT DISTINCT Department FROM Student;
SELECT * FROM Student ORDER BY Age ASC;
SELECT Name,marks FROM Student ORDER BY marks DESC;
SELECT * FROM Student LIMIT3;
SELECT Name FROM Student WHERE Age>18;
SELECT Department,COUNT(*) FROM Student GROUP BY Department;
SELECT Department FROM Student GROUP BY Department HAVING COUNT(*)>1;

-- Aggregate Function Tasks
-- Task 8: Find the total number of students.
-- Task 9: Find the total marks of all students.
-- Task 10: Find the average marks of all students.
-- Task 11: Find the highest mark.
-- Task 12: Find the lowest mark.
-- Task 13: Display the highest and lowest marks in a single query.

SELECT COUNT(*) FROM Student;
SELECT SUM(marks) FROM Student;
SELECT AVG(marks) FROM Student;
SELECT MAX(marks) FROM Student;
SELECT MIN(marks) FROM Student;
SELECT MAX(marks),MIN(marks) FROM Student;

-- Primary Key and Foreign Key Tasks
-- Task 14: Insert three departments: (1, 'CSE'), (2, 'ECE'), (3, 'IT') into Departments.
-- Task 15: Insert three students into StudentDetails using DeptID values 1, 2 and 3.
-- Task 16: Try inserting a duplicate RollNo into StudentDetails. Observe the error and explain why it occurs.
-- Task 17: Try inserting a StudentDetails record with a DeptID that does not exist in Departments. Observe the error and explain why it occurs.

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

INSERT INTO Departments VALUES(1,'CSE'),(2,'ECE'),(3,'IT');
INSERT INTO StudentDetails (RollNo, Name, DeptID)
VALUES
(101, 'Arun', 1),
(102, 'Priya', 2),
(103, 'Ravi', 3);

INSERT INTO StudentDetails (RollNo) values (101,102,102);
-- Duplicate entry error (ErrorCode:1062) occurs because the column RollNo in table StudentDetails is declared with a primary key constraint

INSERT INTO Departments
VALUES (5, 'Mechanical');

INSERT INTO StudentDetails
VALUES (104, 'Kumar', 6);

-- MySQL raises Error 1452 (Cannot add or update a child row) because the Foreign Key violates referential integrity.

-- Task 18: Display each department and its average marks, showing only departments whose average marks are greater than 80.

CREATE DATABASE StudentDB;
CREATE TABLE Student (ID int,Name char(15),Age int,Department varchar(7),marks INT);
INSERT INTO Student VALUES(101,'Sugi',18,'AIML',91),(102,'Thanu',18,'AIDS',99),(103,'Preethi',24,'IT',93),(104,'Abi',21,'CSE',85),(105,'Rithu',18,'AIML',90),(106,'Sans',18,'ECE',96);
SELECT Departments,AVG(marks) FROM Student GROUP BY Department HAVING
 AVG(marks)>80;

