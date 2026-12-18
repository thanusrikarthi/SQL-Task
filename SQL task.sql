--  Practice Questions
-- Q1. Create a database named StudentDB.
-- Q2. Create a table named Student with ID, Name, Age and Department.
-- Q3. Insert five student records.
-- Q4. Display all student records.
-- Q5. Display only Name and Department.
-- Q6. Find students whose age is greater than 18.
-- Q7. Find students belonging to the ECE department.
-- Q8. Update one student’s age using the student ID.
-- Q9. Delete one student using the ID.
-- Q10. Display students in ascending order of age.
-- Q11. Display unique department names.
-- Q12. Count the total number of student

CREATE DATABASE StudentDB;
CREATE TABLE Student (ID int,Name char(15),Age int,Department varchar(7));
INSERT INTO Student VALUES(101,'Sugi',18,'AIML'),(102,'Thanu',18,'AIDS'),(103,'Preethi',24,'IT'),(104,'Abi',21,'CSE'),(105,'Rithu',18,'AIML'),(106,'Sans',18,'ECE');
SELECT * FROM Student;
SELECT Name,Department from Student;
SELECT * FROM Student where Age>18;
SELECT * FROM Student WHERE Department='ECE';
UPDATE Student SET Age=18 WHERE ID=101;
DELETE FROM Student WHERE ID=105;
SELECT * FROM Student ORDER BY Age ASC;
SELECT DISTINCT Department FROM Student;
SELECT COUNT(*) FROM Student;
