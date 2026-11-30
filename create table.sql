CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    grade VARCHAR(10)
);

INSERT INTO students VALUES (1, 'Ali', 15, 'A');
INSERT INTO students VALUES (2, 'Ahmed', 16, 'B');
INSERT INTO students VALUES (3, 'John', 15, 'A');
INSERT INTO students VALUES (4, 'Sara', 17, 'C');

SELECT * FROM students;

SELECT * FROM students
WHERE age = 15;

SELECT * FROM students
WHERE grade = 'A';