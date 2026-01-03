-- Insert students
INSERT INTO students (name, email, dob, department) VALUES
('Aarav', 'aarav@gmail.com', '2003-05-12', 'CSE'),
('Diya', 'diya@gmail.com', '2002-08-21', 'ECE'),
('Rohit', 'rohit@gmail.com', '2003-02-10', 'CSE'),
('Sneha', 'sneha@gmail.com', '2002-11-30', 'IT');

-- Insert courses
INSERT INTO courses (course_name, credits) VALUES
('Database Management Systems', 4),
('Operating Systems', 3),
('Computer Networks', 3);

-- Insert enrollments
INSERT INTO enrollments (student_id, course_id, marks) VALUES
(1, 1, 85),
(1, 2, 78),
(2, 1, 88),
(3, 3, 92),
(4, 2, 69);
