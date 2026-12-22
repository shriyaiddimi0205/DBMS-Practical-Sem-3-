

CREATE DATABASE academic_records;
USE academic_records;
CREATE TABLE Department (id INT PRIMARY KEY,name VARCHAR(60) UNIQUE NOT NULL);
CREATE TABLE Student (id INT PRIMARY KEY,name VARCHAR(60) NOT NULL,dept_id INT NOT NULL,age INT CHECK(age>=16),FOREIGN KEY(dept_id) REFERENCES Department(id));
CREATE TABLE Faculty (id INT PRIMARY KEY,name VARCHAR(60) NOT NULL,dept_id INT,FOREIGN KEY(dept_id) REFERENCES Department(id));
CREATE TABLE Course (id INT PRIMARY KEY,title VARCHAR(60) NOT NULL,faculty_id INT,FOREIGN KEY(faculty_id) REFERENCES Faculty(id));
CREATE TABLE Enrollment (student_id INT,course_id INT,PRIMARY KEY(student_id,course_id),FOREIGN KEY(student_id) REFERENCES Student(id),FOREIGN KEY(course_id) REFERENCES Course(id));
INSERT INTO Department VALUES (1,'CSE'),(2,'IT'),(3,'ECE');
INSERT INTO Student VALUES (1,'Asha',1,19),(2,'Ravi',1,20),(3,'Neha',2,19),(4,'Amit',2,21),(5,'Priya',3,20),(6,'Kiran',3,19),(7,'Dev',1,20),(8,'Meera',2,21);
INSERT INTO Faculty VALUES (1,'Mehta',1),(2,'Shah',2),(3,'Rao',3),(4,'Patel',1);
INSERT INTO Course VALUES (1,'DBMS',1),(2,'Java',4),(3,'Networks',2),(4,'OS',2),(5,'Digital',3),(6,'Math',3);
INSERT INTO Enrollment VALUES (1,1),(1,2),(2,1),(2,2),(3,3),(3,4),(4,3),(5,5),(5,6),(6,5),(7,1),(8,4);
ALTER TABLE Student ADD COLUMN email VARCHAR(100);
UPDATE Student SET email='asha@example.com' WHERE id=1;
DELETE FROM Enrollment WHERE student_id=8 AND course_id=4;
SELECT * FROM Student;
SELECT * FROM Enrollment;

