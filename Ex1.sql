CREATE DATABASE course_system;
USE course_system;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    instructor_id INT NOT NULL
);

INSERT INTO Courses (title, price, instructor_id) VALUES
('SQL Basic', 100, 1),
('Python Basic', 200, 2),
('Web Development', 400, 3),
('AI Intro', 500, 4);


INSERT INTO Courses (title, price, instructor_id) VALUES
('Advanced SQL', 300, 5),
('Database Design', 400, 5),
('Performance SQL', 300, 5),
('Data Modeling', 500, 5);

INSERT INTO Courses (title, price, instructor_id) VALUES
('UI/UX Design', 400, 6),
('Cloud Basics', 500, 7);

-- Lỗi: Subquery trả về nhiều dòng nên không dùng được "="
/*
SELECT title, price
FROM Courses
WHERE price = (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);
*/

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);