
CREATE DATABASE payroll;
USE payroll;
CREATE TABLE Employee (id INT PRIMARY KEY,name VARCHAR(60),dept_id INT,basic DECIMAL(10,2),allowance DECIMAL(10,2),deduction DECIMAL(10,2));
CREATE TABLE Salary_Transaction (employee_id INT, pay_month CHAR(7),net DECIMAL(10,2),PRIMARY KEY(employee_id,pay_month),FOREIGN KEY(employee_id) REFERENCES Employee(id));
INSERT INTO Employee VALUES (1,'Asha',1,30000,5000,2000),(2,'Ravi',1,25000,4000,1000);
DELIMITER $$
CREATE FUNCTION net_salary(b DECIMAL(10,2),a DECIMAL(10,2),d DECIMAL(10,2)) RETURNS DECIMAL(10,2) DETERMINISTIC NO SQL
BEGIN
 IF b<0 OR a<0 OR d<0 OR d>b+a THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid salary'; END IF;
 RETURN b+a-d;
END$$
CREATE PROCEDURE process_payroll(IN p_dept INT, IN p_month CHAR(7))
BEGIN
 DECLARE done INT DEFAULT 0;
 DECLARE emp INT;
 DECLARE b,a,d DECIMAL(10,2);
 DECLARE cur CURSOR FOR SELECT id,basic,allowance,deduction FROM Employee WHERE dept_id=p_dept;
 DECLARE CONTINUE HANDLER FOR NOT FOUND SET done=1;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 IF p_dept IS NULL OR p_dept<=0 OR p_month IS NULL OR p_month NOT REGEXP '^[0-9]{4}-(0[1-9]|1[0-2])$' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid department or month'; END IF;
 START TRANSACTION;
 OPEN cur;
 read_loop: LOOP
 FETCH cur INTO emp,b,a,d;
 IF done=1 THEN LEAVE read_loop; END IF;
 INSERT INTO Salary_Transaction VALUES (emp,p_month,net_salary(b,a,d));
 END LOOP;
 CLOSE cur;
 COMMIT;
END$$
DELIMITER ;
SELECT net_salary(30000,5000,2000);
CALL process_payroll(1,'2026-01');
SELECT * FROM Salary_Transaction;

