BASIC QUERIES

-- View all students
SELECT * FROM students;

-- Students from CSE department
SELECT * FROM students WHERE department = 'CSE';

JOIN QUERIES

-- Student name with their courses
SELECT s.name, c.course_name, e.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

AGGREGATE FUNCTIONS

-- Average marks per course
SELECT c.course_name, AVG(e.marks) AS avg_marks
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

TOP SCORERS 

-- Students scoring above 80
SELECT s.name, e.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.marks > 80;

SUBQUERY

-- Students enrolled in more than one course
SELECT name FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
    GROUP BY student_id
    HAVING COUNT(course_id) > 1
);

RANKING


-- Rank students by marks
SELECT s.name, e.marks,
RANK() OVER (ORDER BY e.marks DESC) AS rank_position
FROM students s
JOIN enrollments e ON s.student_id = e.student_id;
