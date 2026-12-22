-- Active: 1797924817969@@127.0.0.1@3306@mysql


CREATE DATABASE online_exam;
USE online_exam;
CREATE TABLE Student (id INT PRIMARY KEY,email VARCHAR(100) UNIQUE NOT NULL);
CREATE TABLE Subject (id INT PRIMARY KEY,code VARCHAR(20) UNIQUE NOT NULL);
CREATE TABLE Exam (id INT PRIMARY KEY,subject_id INT NOT NULL, FOREIGN KEY(subject_id) REFERENCES Subject(id));
CREATE TABLE Question (id INT PRIMARY KEY,exam_id INT NOT NULL,marks INT NOT NULL CHECK(marks>0), FOREIGN KEY(exam_id) REFERENCES Exam(id));
CREATE TABLE Student_Response (student_id INT,question_id INT,answer_text VARCHAR(100), PRIMARY KEY(student_id,question_id), FOREIGN KEY(student_id) REFERENCES Student(id), FOREIGN KEY(question_id) REFERENCES Question(id));
INSERT INTO Student VALUES (1,'a@example.com');
INSERT INTO Subject VALUES (1,'DBMS');
INSERT INTO Exam VALUES (1,1);
INSERT INTO Question VALUES (1,1,2);
INSERT INTO Student_Response VALUES (1,1,'A');
SELECT * FROM Student_Response;
