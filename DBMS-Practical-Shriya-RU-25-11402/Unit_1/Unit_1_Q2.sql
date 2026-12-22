-- Active: 1797924817969@@127.0.0.1@3306@mysql

CREATE DATABASE university_blueprint;
USE university_blueprint;
CREATE TABLE Department (dept_id INT PRIMARY KEY, name VARCHAR(80) NOT NULL);
CREATE TABLE Student (student_id INT PRIMARY KEY, name VARCHAR(80), dept_id INT, FOREIGN KEY(dept_id) REFERENCES Department(dept_id));
CREATE TABLE Course (course_id INT PRIMARY KEY, title VARCHAR(80), dept_id INT, FOREIGN KEY(dept_id) REFERENCES Department(dept_id));
CREATE TABLE Enrollment (student_id INT, course_id INT, grade CHAR(2), PRIMARY KEY(student_id,course_id), FOREIGN KEY(student_id) REFERENCES Student(student_id), FOREIGN KEY(course_id) REFERENCES Course(course_id));
INSERT INTO Department VALUES (1,'CSE');
INSERT INTO Student VALUES (1,'Asha',1);
INSERT INTO Course VALUES (1,'DBMS',1);
INSERT INTO Enrollment VALUES (1,1,'A');
CREATE VIEW StudentResults AS SELECT s.student_id,s.name,c.title,e.grade FROM Student s JOIN Enrollment e ON s.student_id=e.student_id JOIN Course c ON c.course_id=e.course_id;
SELECT * FROM StudentResults;
CREATE INDEX idx_course_dept ON Course(dept_id);
SELECT * FROM StudentResults;
