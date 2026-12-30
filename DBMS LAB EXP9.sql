USE dbms_lab;

-- Q1. List departments where faculty members are working
SELECT DISTINCT D.DeptName, F.FacName
FROM DEPARTMENT D
INNER JOIN FACULTY F
ON D.DeptName = F.Dept;

-- Q2. Find students who have no score in any course
SELECT S.Name, A.CourseNo
FROM STUDENT S
LEFT JOIN ASSESSMENT A
ON S.RegNo = A.RegNo
WHERE A.RegNo IS NULL;

-- Q3. List courses taken by faculty named Kamal
-- belonging to ECE department
SELECT F.FacName, C.CourseDesc
FROM FACULTY F
INNER JOIN COURSE C
ON F.FacNo = C.FacNo
WHERE F.Dept = 'ECE'
AND F.FacName = 'Kamal';