CREATE DATABASE IF NOT EXISTS sql_assignment;
USE sql_assignment;
-- Q1
-- Query the total number of records.
SELECT COUNT(*) AS TotalRecords
FROM student_grades_assignment;

-- Q2
-- Query the average grade of all students.
SELECT AVG(Grade * 1.0) AS AverageGrade
FROM student_grades_assignment;

-- Q3
-- Query the highest grade obtained.
SELECT MAX(Grade) AS HighestGrade
FROM student_grades_assignment;

-- Q4
-- Query the lowest grade obtained.
SELECT MIN(Grade) AS LowestGrade
FROM student_grades_assignment;

-- Q5
-- Query the number of distinct students.
SELECT COUNT(DISTINCT StudentID) AS StudentCount
FROM student_grades_assignment;

-- Q6
-- Query the average grade for each course.
SELECT CourseID, AVG(Grade * 1.0) AS AverageGrade
FROM student_grades_assignment
GROUP BY CourseID
ORDER BY CourseID;

-- Q7
-- Query the number of students in each department.
SELECT Department, COUNT(DISTINCT StudentID) AS StudentCount
FROM student_grades_assignment
GROUP BY Department
ORDER BY Department;

-- Q8
-- Query the maximum grade for each course.
SELECT CourseID, MAX(Grade) AS MaxGrade
FROM student_grades_assignment
GROUP BY CourseID
ORDER BY CourseID;

-- Q9
-- Query the minimum grade for each department.
SELECT Department, MIN(Grade) AS MinGrade
FROM student_grades_assignment
GROUP BY Department
ORDER BY Department;

-- Q10
-- Query the number of courses taken by each student.
SELECT StudentID, COUNT(DISTINCT CourseID) AS CourseCount
FROM student_grades_assignment
GROUP BY StudentID
ORDER BY StudentID;

-- Question 11
-- Query courses where the average grade is greater than 75.
SELECT CourseID, AVG(Grade * 1.0) AS AverageGrade
FROM student_grades_assignment
GROUP BY CourseID
HAVING AVG(Grade * 1.0) > 75
ORDER BY CourseID;

-- Q12
-- Query students who have taken more than 3 courses.
SELECT StudentID, COUNT(DISTINCT CourseID) AS CourseCount
FROM student_grades_assignment
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) > 3
ORDER BY StudentID;

-- Question 13
-- Query departments where the average grade is less than 65.
SELECT Department, AVG(Grade * 1.0) AS AverageGrade
FROM student_grades_assignment
GROUP BY Department
HAVING AVG(Grade * 1.0) < 65
ORDER BY Department;

-- Q14
-- Query students whose maximum grade is 100.
SELECT StudentID, MAX(Grade) AS MaxGrade
FROM student_grades_assignment
GROUP BY StudentID
HAVING MAX(Grade) = 100
ORDER BY StudentID;

-- Q15
-- Query courses that have been taken by at least 20 students.
SELECT CourseID, COUNT(DISTINCT StudentID) AS StudentCount
FROM student_grades_assignment
GROUP BY CourseID
HAVING COUNT(DISTINCT StudentID) >= 20
ORDER BY CourseID;

-- Q16
-- Query students who have taken at least 4 courses and whose average grade is greater than 80.
SELECT StudentID, COUNT(DISTINCT CourseID) AS CourseCount, AVG(Grade * 1.0) AS AverageGrade
FROM student_grades_assignment
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) >= 4
   AND AVG(Grade * 1.0) > 80
ORDER BY StudentID;

-- Q17
-- Query departments where the maximum grade is at least twice the average grade.
SELECT Department, MAX(Grade) AS MaxGrade, AVG(Grade * 1.0) AS AverageGrade
FROM student_grades_assignment
GROUP BY Department
HAVING MAX(Grade) >= 2 * AVG(Grade * 1.0)
ORDER BY Department;

-- Q18
-- Query courses whose average grade is higher than the overall average grade.
SELECT CourseID, AVG(Grade * 1.0) AS AverageGrade
FROM student_grades_assignment
GROUP BY CourseID
HAVING AVG(Grade * 1.0) > (SELECT AVG(Grade * 1.0) FROM student_grades_assignment)
ORDER BY CourseID;

-- Q19
-- Query students whose lowest grade is greater than 70.
SELECT StudentID, MIN(Grade) AS MinGrade
FROM student_grades_assignment
GROUP BY StudentID
HAVING MIN(Grade) > 70
ORDER BY StudentID;

-- Q20
-- Query students whose lowest grade is greater than 70.
SELECT StudentID, MIN(Grade) AS MinGrade
FROM student_grades_assignment
GROUP BY StudentID
HAVING MIN(Grade) > 70
ORDER BY StudentID;