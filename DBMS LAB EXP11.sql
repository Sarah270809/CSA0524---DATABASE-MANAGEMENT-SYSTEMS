USE dbms_lab;

-- Create table with AUTO_INCREMENT
CREATE TABLE IF NOT EXISTS DBMS_Stud_Exp11 (
    RegNo INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(30),
    Department VARCHAR(30)
);

-- Q1. Populate register number using AUTO_INCREMENT
INSERT INTO DBMS_Stud_Exp11 (Name, Department)
VALUES
('Anu', 'CSE'),
('Ravi', 'ECE'),
('Priya', 'IT');

SELECT * FROM DBMS_Stud_Exp11;

-- Q2. Manually populate register number
INSERT INTO DBMS_Stud_Exp11 (RegNo, Name, Department)
VALUES (100, 'Kamal', 'CSE');

SELECT * FROM DBMS_Stud_Exp11;

-- Q3. Drop AUTO_INCREMENT
ALTER TABLE DBMS_Stud_Exp11
MODIFY RegNo INT NOT NULL;

SELECT * FROM DBMS_Stud_Exp11;