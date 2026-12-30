USE dbms_lab;

-- Q1. Count students registered for each course
SELECT C.CourseDesc,
       COUNT(DISTINCT SC.RegNo) AS Students_Registered
FROM COURSE C
JOIN STUDENT_COURSE SC ON C.CourseNo = SC.CourseNo
GROUP BY C.CourseNo, C.CourseDesc
HAVING COUNT(DISTINCT SC.RegNo) > 0;

-- Q2. Count courses registered by each student
SELECT S.RegNo, S.Name,
       COUNT(DISTINCT SC.CourseNo) AS Courses_Registered
FROM STUDENT S
JOIN STUDENT_COURSE SC ON S.RegNo = SC.RegNo
GROUP BY S.RegNo, S.Name
HAVING COUNT(DISTINCT SC.CourseNo) > 0;

-- Q3. Display students in ascending order of RegNo
SELECT Name, Gender, MobileNo
FROM STUDENT
ORDER BY RegNo ASC;

-- Q4. List older faculty members first
SELECT *
FROM FACULTY
ORDER BY DOB ASC;