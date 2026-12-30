USE dbms_lab;

-- Q1. Update student name whose RegNo is 191711342
UPDATE STUDENT
SET Name = 'Rani'
WHERE RegNo = 191711342
LIMIT 1;

SELECT * FROM STUDENT;


-- Q2. Delete resigned faculty (Kamal)
DELETE FROM FACULTY
WHERE FacNo = 'F001'
LIMIT 1;

SELECT * FROM FACULTY;


-- Q3. Modify age of faculty Mohan to 59
UPDATE FACULTY
SET Age = 59
WHERE FacName = 'Mohan'
LIMIT 1;

SELECT * FROM FACULTY;


-- Q4. Remove all faculty having age over 65
DELETE FROM FACULTY
WHERE Age > 65
LIMIT 1000;

SELECT * FROM FACULTY;