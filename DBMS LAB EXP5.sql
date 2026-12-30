USE dbms_lab;

-- Q1. Display registration number, name and DOB of all students
SELECT RegNo, Name, DOB
FROM STUDENT;


-- Q2. List all female students
SELECT *
FROM STUDENT
WHERE Gender = 'F';


-- Q3. List students registered for C001 course
SELECT *
FROM STUDENT_COURSE
WHERE CourseNo = 'C001';


-- Q4. Display faculty who joined before November 2014
SELECT *
FROM FACULTY
WHERE DOJ < '2014-11-01';


-- Q5. Display courses not allotted to hall H001
SELECT *
FROM COURSE
WHERE HallNo <> 'H001';


-- Q6. List students whose name ends with 'sh'
SELECT *
FROM STUDENT
WHERE Name LIKE '%sh';


-- Q7. Display students whose name contains 'sh'
SELECT *
FROM STUDENT
WHERE Name LIKE '%sh%';


-- Q8. Find students in cities containing 'Sal'
SELECT *
FROM STUDENT
WHERE City LIKE '%Sal%';


-- Q9. Display students whose names do not contain six letters
SELECT *
FROM STUDENT
WHERE CHAR_LENGTH(Name) <> 6;


-- Q10. Find students whose names contain 'am'
SELECT *
FROM STUDENT
WHERE Name LIKE '%am%';