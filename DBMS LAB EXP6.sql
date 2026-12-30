USE dbms_lab;

-- Q1. List the types of Statistics and Programming courses
SELECT CourseType, CourseDesc
FROM COURSE
WHERE CourseDesc IN ('Statistics', 'Programming');

-- Q2. Display CourseNos whose scores are between 50 and 80
SELECT DISTINCT CourseNo
FROM ASSESSMENT
WHERE Score BETWEEN 50 AND 80;

-- Q3. Find the average mark of C002
SELECT AVG(Score) AS Average_Mark
FROM ASSESSMENT
WHERE CourseNo = 'C002';

-- Q4. Find maximum and minimum marks for C002
SELECT MAX(Score) AS Maximum_Mark,
       MIN(Score) AS Minimum_Mark
FROM ASSESSMENT
WHERE CourseNo = 'C002';

-- Q5. Find maximum, minimum and average marks for each course
SELECT CourseNo,
       MAX(Score) AS Maximum_Mark,
       MIN(Score) AS Minimum_Mark,
       AVG(Score) AS Average_Mark
FROM ASSESSMENT
GROUP BY CourseNo;

-- Q6. Display course names and average marks
SELECT C.CourseDesc, AVG(A.Score) AS Average_Mark
FROM COURSE C
JOIN ASSESSMENT A ON C.CourseNo = A.CourseNo
GROUP BY C.CourseNo, C.CourseDesc;

-- Q7. Calculate the sum of all scores
SELECT SUM(Score) AS Total_Score
FROM ASSESSMENT;

-- Q8. Count students registered for each course
SELECT C.CourseDesc,
       COUNT(DISTINCT SC.RegNo) AS Students_Registered
FROM COURSE C
JOIN STUDENT_COURSE SC ON C.CourseNo = SC.CourseNo
GROUP BY C.CourseNo, C.CourseDesc;

-- Q9. Count courses registered by each student
SELECT S.RegNo, S.Name,
       COUNT(DISTINCT SC.CourseNo) AS Courses_Registered
FROM STUDENT S
JOIN STUDENT_COURSE SC ON S.RegNo = SC.RegNo
GROUP BY S.RegNo, S.Name;SS