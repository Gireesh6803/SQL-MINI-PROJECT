CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50)
);

CREATE TABLE marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    score INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO students VALUES
(1, 'Arjun', 'CSE'),
(2, 'Kiran', 'ECE'),
(3, 'Meera', 'IT');

INSERT INTO marks VALUES
(1, 1, 'Maths', 88),
(2, 1, 'DBMS', 92),
(3, 2, 'Maths', 76),
(4, 3, 'DBMS', 81),
(5, 3, 'Maths', 95);

SELECT s.name, AVG(m.score) AS avg_score
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY avg_score DESC;

SELECT s.name, m.subject, m.score
FROM students s
JOIN marks m ON s.student_id = m.student_id
WHERE m.score > 85;

SELECT s.department, AVG(m.score) AS dept_avg
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.department;
