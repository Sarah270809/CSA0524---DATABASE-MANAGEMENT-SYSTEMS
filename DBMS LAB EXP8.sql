USE dbms_lab;

-- Q1. Students whose score is greater than average score
SELECT S.RegNo, S.Name, A.CourseNo, A.Score
FROM STUDENT S
JOIN ASSESSMENT A ON S.RegNo = A.RegNo
WHERE A.Score > (
    SELECT AVG(Score)
    FROM ASSESSMENT
);

-- Q2. Students who have written more than one assessment test
SELECT S.RegNo, S.Name, COUNT(*) AS Assessment_Count
FROM STUDENT S
JOIN ASSESSMENT A ON S.RegNo = A.RegNo
GROUP BY S.RegNo, S.Name
HAVING COUNT(*) > 1;

-- Q3. Faculty member who joined recently and joining date
SELECT FacNo, FacName, DOJ
FROM FACULTY
ORDER BY DOJ DESC
LIMIT 1;

-- Q4. Course and scores greater than the average score
-- of each respective course
SELECT A.CourseNo, A.Score
FROM ASSESSMENT A
WHERE A.Score > (
    SELECT AVG(B.Score)
    FROM ASSESSMENT B
    WHERE B.CourseNo = A.CourseNo
);