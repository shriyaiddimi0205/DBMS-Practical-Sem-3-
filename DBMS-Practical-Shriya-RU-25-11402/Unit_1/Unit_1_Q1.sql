-- Active: 1797924817969@@127.0.0.1@3306@mysql

CREATE DATABASE clinic;
USE clinic;
CREATE TABLE Patient (id INT PRIMARY KEY, name VARCHAR(80) NOT NULL);
CREATE TABLE Doctor (id INT PRIMARY KEY, name VARCHAR(80) NOT NULL);
CREATE TABLE Appointment (id INT PRIMARY KEY, patient_id INT NOT NULL, doctor_id INT NOT NULL, visit_time DATETIME NOT NULL, FOREIGN KEY(patient_id) REFERENCES Patient(id), FOREIGN KEY(doctor_id) REFERENCES Doctor(id), UNIQUE(doctor_id,visit_time));
CREATE TABLE Prescription (id INT PRIMARY KEY, appointment_id INT NOT NULL, medicine VARCHAR(100), FOREIGN KEY(appointment_id) REFERENCES Appointment(id));
CREATE TABLE Billing (id INT PRIMARY KEY, appointment_id INT NOT NULL, amount DECIMAL(10,2) CHECK(amount>=0), FOREIGN KEY(appointment_id) REFERENCES Appointment(id));
INSERT INTO Patient VALUES (1,'Asha');
INSERT INTO Doctor VALUES (1,'Dr Mehta');
INSERT INTO Appointment VALUES (1,1,1,'2026-01-10 10:00:00');
INSERT INTO Prescription VALUES (1,1,'Sample medicine');
INSERT INTO Billing VALUES (1,1,500);
SELECT p.name,d.name,a.visit_time,b.amount FROM Appointment a JOIN Patient p ON p.id=a.patient_id JOIN Doctor d ON d.id=a.doctor_id JOIN Billing b ON b.appointment_id=a.id;
