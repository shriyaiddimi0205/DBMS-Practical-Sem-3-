
CREATE DATABASE algebra_workbench;
USE algebra_workbench;
CREATE TABLE Department (dept_id INT PRIMARY KEY, dept_name VARCHAR(60));
CREATE TABLE Student (student_id INT PRIMARY KEY,name VARCHAR(60),dept_id INT, FOREIGN KEY(dept_id) REFERENCES Department(dept_id));
CREATE TABLE Course (course_id INT PRIMARY KEY,title VARCHAR(60),dept_id INT, FOREIGN KEY(dept_id) REFERENCES Department(dept_id));
CREATE TABLE Enrollment (student_id INT,course_id INT,grade CHAR(2),PRIMARY KEY(student_id,course_id),FOREIGN KEY(student_id) REFERENCES Student(student_id),FOREIGN KEY(course_id) REFERENCES Course(course_id));
INSERT INTO Department VALUES (1,'CSE'),(2,'IT');
INSERT INTO Student VALUES (1,'Asha',1),(2,'Ravi',2);
INSERT INTO Course VALUES (1,'DBMS',1),(2,'Java',1),(3,'Networks',2);
INSERT INTO Enrollment VALUES (1,1,'A'),(1,2,'B'),(2,1,'B');

SELECT * FROM Student WHERE dept_id=1;

SELECT DISTINCT s.name FROM Student s JOIN Enrollment e ON s.student_id=e.student_id WHERE e.course_id=1;

SELECT * FROM Course c WHERE NOT EXISTS (SELECT 1 FROM Enrollment e WHERE e.course_id=c.course_id);

SELECT s.* FROM Student s WHERE NOT EXISTS (SELECT 1 FROM Course c WHERE c.dept_id=1 AND NOT EXISTS (SELECT 1 FROM Enrollment e WHERE e.student_id=s.student_id AND e.course_id=c.course_id));

SELECT student_id FROM Enrollment WHERE course_id=1 UNION SELECT student_id FROM Enrollment WHERE course_id=2;

SELECT * FROM Course WHERE dept_id=1;
SELECT * FROM Enrollment;
SELECT s.name,e.course_id FROM Student s JOIN Enrollment e ON s.student_id=e.student_id;
