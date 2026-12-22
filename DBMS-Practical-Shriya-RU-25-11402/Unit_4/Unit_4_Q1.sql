
CREATE DATABASE fd_analyzer;
USE fd_analyzer;
CREATE TABLE University_Record (student_id INT,student_name VARCHAR(60),dept_id INT,dept_name VARCHAR(60),course_id INT,course_name VARCHAR(60),faculty_id INT,faculty_name VARCHAR(60),grade CHAR(2),PRIMARY KEY(student_id,course_id));
INSERT INTO University_Record VALUES (1,'Asha',1,'CSE',1,'DBMS',1,'Mehta','A'),(1,'Asha',1,'CSE',2,'Java',2,'Shah','B'),(2,'Ravi',1,'CSE',1,'DBMS',1,'Mehta','B');
SELECT * FROM University_Record;

SELECT student_id,course_id,dept_name,faculty_name FROM University_Record;
