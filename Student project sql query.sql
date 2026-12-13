
CREATE DATABASE student_performance_db;

USE student_performance_db;

CREATE TABLE students (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Python INT,
    Sqls INT,
    Statistics INT,
    Total INT,
    Average DECIMAL(5,2)
);
DESCRIBE students;
USE student_performance_db;

SELECT * FROM students;
SELECT COUNT(*) FROM students;
SELECT * FROM students;
SELECT COUNT(*) AS Total_Students
FROM students;

SELECT
SUM(Python) AS Total_Python,
SUM(Sqls) AS Total_SQL,
SUM(Statistics) AS Total_Statistics
FROM students;

SELECT
AVG(Python) AS Python_Average,
AVG(sqls) AS SQL_Average,
AVG(Statistics) AS Statistics_Average
FROM students;

SELECT
MAX(Python) AS Highest_Python,
MAX(sqls) AS Highest_SQL,
MAX(Statistics) AS Highest_Statistics
FROM students;

SELECT
MIN(Python) AS Lowest_Python,
MIN(sqls) AS Lowest_SQL,
MIN(Statistics) AS Lowest_Statistics
FROM students;

SELECT Name, Python
FROM students
ORDER BY Python DESC
LIMIT 1;

SELECT
    Name,
    AVG(Python) AS Average_Marks
FROM students
GROUP BY Name;

SELECT
    Name,
    AVG(Python) AS Average_Marks
FROM students
GROUP BY Name
HAVING AVG(sqls) > 80;


SELECT
    Name,
    (Python + sqls + Statistics) / 3 AS Average_Marks
FROM students
WHERE (Python + sqls + Statistics) / 3 > 80
ORDER BY Average_Marks DESC;


SELECT
    AVG(Python) AS Overall_Python_Average
FROM students;

SELECT Name, Python
FROM students
WHERE Python > (
    SELECT AVG(Python)
    FROM students
);

SELECT Name, Python
FROM students
WHERE Python = (
    SELECT MAX(Python)
    FROM students
);

SELECT Name, sqls
FROM students
WHERE sqls > (
    SELECT AVG(sqls)
    FROM students
);

SELECT Name, Python
FROM students
WHERE Python > (
    SELECT AVG(Python)
    FROM students
);

SELECT Name, Python
FROM students
WHERE Python = (
    SELECT MAX(Python)
    FROM students
);


CREATE TABLE departments (
    Student_ID INT,
    Department VARCHAR(50)
);

INSERT INTO departments (Student_ID, Department)
VALUES
(1, 'Data Science'),
(2, 'Computer Science'),
(3, 'Data Science'),
(4, 'Information Technology'),
(5, 'Computer Science'),
(6, 'Data Science'),
(7, 'Information Technology'),
(8, 'Computer Science');

SELECT * FROM departments;


SELECT
    s.Student_ID,
    s.Name,
    d.Department
FROM students s
INNER JOIN departments d
ON s.Student_ID = d.Student_ID;


SELECT
    s.Student_ID,
    s.Name,
    d.Department
FROM students s
LEFT JOIN departments d
ON s.Student_ID = d.Student_ID;

SELECT * FROM departments;

SELECT
    s.Student_ID,
    s.Name,
    d.Department
FROM students s
INNER JOIN departments d
ON s.Student_ID = d.Student_ID;

SELECT
    s.Student_ID,
    s.Name,
    d.Department
FROM students s
LEFT JOIN departments d
ON s.Student_ID = d.Student_ID;

SELECT
    Students.Name,
    Marks.Total
FROM Students
RIGHT JOIN Marks
ON Students.StudentID = Marks.StudentID;

SHOW TABLES;
DESCRIBE students;
DESCRIBE student_performance_cleaned;

SELECT
    students.Student_ID,
    students.Name,
    student_performance_cleaned.Total,
    student_performance_cleaned.Average
FROM students
RIGHT JOIN student_performance_cleaned
ON students.Student_ID = student_performance_cleaned.Student_ID;

SELECT
    s.Student_ID,
    s.Name,
    p.Total,
    p.Average
FROM students s
LEFT JOIN student_performance_cleaned p
ON s.Student_ID = p.Student_ID

UNION ALL

SELECT
    p.Student_ID,
    s.Name,
    p.Total,
    p.Average
FROM students s
RIGHT JOIN student_performance_cleaned p
ON s.Student_ID = p.Student_ID
WHERE s.Student_ID IS NULL;

SELECT
    s.Name,
    p.Total
FROM students s
CROSS JOIN student_performance_cleaned p;

SELECT
    A.Name AS Student1,
    B.Name AS Student2
FROM students A
JOIN students B
ON A.Student_ID < B.Student_ID;

SELECT *
FROM student_performance_cleaned
WHERE Total > (
    SELECT AVG(Total)
    FROM student_performance_cleaned
);

SELECT *
FROM students
WHERE Student_ID IN (
    SELECT Student_ID
    FROM student_performance_cleaned
    WHERE Total > 300
);

SELECT *
FROM students
WHERE Student_ID IN (
    SELECT Student_ID
    FROM student_performance_cleaned
    WHERE Average > 70
);

SELECT *
FROM student_performance_cleaned p1
WHERE Total > (
    SELECT AVG(p2.Total)
    FROM student_performance_cleaned p2
    WHERE p2.Student_ID = p1.Student_ID
);

SELECT Student_ID, COUNT(*) AS Total_Records
FROM student_performance_cleaned
GROUP BY Student_ID;

SELECT *
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM student_performance_cleaned p
    WHERE p.Student_ID = s.Student_ID
);

SELECT *
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM student_performance_cleaned p
    WHERE p.Student_ID = s.Student_ID
);

WITH Good_Students AS (
    SELECT *
    FROM student_performance_cleaned
    WHERE Average > 70
)
SELECT *
FROM Good_Students;

WITH Performance AS (
    SELECT Student_ID, Total, Average
    FROM student_performance_cleaned
),
Good_Students AS (
    SELECT *
    FROM Performance
    WHERE Average > 70
)
SELECT *
FROM Good_Students;

WITH Student_Summary AS (
    SELECT
        Student_ID,
        COUNT(*) AS Total_Records,
        AVG(Total) AS Avg_Total
    FROM student_performance_cleaned
    GROUP BY Student_ID
)
SELECT *
FROM Student_Summary
ORDER BY Avg_Total DESC;

WITH Student_Summary AS (
    SELECT
        Student_ID,
        AVG(Total) AS Avg_Total
    FROM student_performance_cleaned
    GROUP BY Student_ID
)
SELECT *
FROM Student_Summary
HAVING Avg_Total > 200;

SELECT
    Student_ID,
    Total,
    ROW_NUMBER() OVER (
        ORDER BY Total DESC
    ) AS Row_Num
FROM student_performance_cleaned;

SELECT
    Student_ID,
    Total,
    RANK() OVER (
        ORDER BY Total DESC
    ) AS Student_Rank
FROM student_performance_cleaned;

SELECT
    Student_ID,
    Total,
    DENSE_RANK() OVER (
        ORDER BY Total DESC
    ) AS dense_Ranks
FROM student_performance_cleaned;

SELECT
    Student_ID,
    Total,
    RANK() OVER (
        PARTITION BY Student_ID
        ORDER BY Total DESC
    ) AS Student_Rank
FROM student_performance_cleaned;

SELECT
    Student_ID,
    Total,
    LAG(Total) OVER (
        ORDER BY Total DESC
    ) AS Previous_Total
FROM student_performance_cleaned;

SELECT
    Student_ID,
    Total,
    LEAD(Total) OVER (
        ORDER BY Total DESC
    ) AS Next_Total
FROM student_performance_cleaned;

SELECT
    Student_ID,
    Total,
    Average,

    ROW_NUMBER() OVER (
        ORDER BY Total DESC
    ) AS Row_Num,

    RANK() OVER (
        ORDER BY Total DESC
    ) AS Student_Rank,

    DENSE_RANK() OVER (
        ORDER BY Total DESC
    ) AS Denses_Rank,

    LAG(Total) OVER (
        ORDER BY Total DESC
    ) AS Previous_Total

FROM student_performance_cleaned;

SELECT
    Student_ID,
    Total,
    Average
FROM student_performance_cleaned
ORDER BY Total ASC
LIMIT 5;

SELECT
    COUNT(*) AS Total_Records,
    ROUND(AVG(Total), 2) AS Class_Average,
    MAX(Total) AS Highest_Total,
    MIN(Total) AS Lowest_Total,
    ROUND(SUM(Total), 2) AS Overall_Total
FROM student_performance_cleaned;

SELECT
    CASE
        WHEN Average >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS Result,
    COUNT(*) AS Total_Students
FROM student_performance_cleaned
GROUP BY Result;

SELECT
    CASE
        WHEN Average >= 75 THEN 'Excellent'
        WHEN Average >= 60 THEN 'Good'
        WHEN Average >= 40 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS Performance_Category,
    COUNT(*) AS Total_Students
FROM student_performance_cleaned
GROUP BY Performance_Category
ORDER BY Total_Students DESC;

DESCRIBE student_performance_cleaned;

SELECT
    'Python' AS Subject,
    ROUND(AVG(Python), 2) AS Average_Marks
FROM student_performance_cleaned

UNION ALL

SELECT
    'SQL',
    ROUND(AVG(`SQL`), 2)
FROM student_performance_cleaned

UNION ALL

SELECT
    'Statistics',
    ROUND(AVG(Statistics), 2)
FROM student_performance_cleaned;

SELECT
    'Python' AS Subject,
    SUM(CASE WHEN Python >= 30 THEN 1 ELSE 0 END) AS Pass_Count,
    SUM(CASE WHEN Python < 30 THEN 1 ELSE 0 END) AS Fail_Count
FROM student_performance_cleaned

UNION ALL

SELECT
    'SQLs',
    SUM(CASE WHEN `SQL` >= 30 THEN 1 ELSE 0 END),
    SUM(CASE WHEN `SQL` < 30 THEN 1 ELSE 0 END)
FROM student_performance_cleaned

UNION ALL

SELECT
    'Statistics',
    SUM(CASE WHEN Statistics >= 30 THEN 1 ELSE 0 END),
    SUM(CASE WHEN Statistics < 30 THEN 1 ELSE 0 END)
FROM student_performance_cleaned;

SELECT
    'Python' AS Subject,
    MAX(Python) AS Highest_Marks,
    MIN(Python) AS Lowest_Marks
FROM student_performance_cleaned

UNION ALL

SELECT
    'SQLs',
    MAX(`SQL`),
    MIN(`SQL`)
FROM student_performance_cleaned

UNION ALL

SELECT
    'Statistics',
    MAX(Statistics),
    MIN(Statistics)
FROM student_performance_cleaned;






CREATE OR REPLACE VIEW student_performance_dashboard AS
SELECT
    Student_ID,
    Name,
    Python,
    `SQL` AS SQLs,
    Statistics,
    Total,
    Average,
    CASE
        WHEN Average >= 75 THEN 'Excellent'
        WHEN Average >= 60 THEN 'Good'
        WHEN Average >= 40 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS Performance_Category
FROM student_performance_cleaned;

SELECT * FROM student_performance_dashboard;

SELECT * FROM student_performance_dashboard;