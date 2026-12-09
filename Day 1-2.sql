CREATE TABLE students(
name VARCHAR(50),
age INT,
city VARCHAR(50)
);

INSERT INTO students VALUES('RAVI',20,'CHENNAI');
INSERT INTO students VALUES('PRIYA',21,'THIRUPUR'); --CASE INSENSITIVE
SELECT name,age,city FROM students;  /* TWO LINE COMMENT*/
DELETE FROM students;
SELECT * FROM students;
--EQUAL TO OPERATOR
SELECT * FROM students WHERE city = 'Erode';
--not equal to operator
SELECT * FROM students WHERE city != 'Erode';
SELECT * FROM students WHERE city <> 'Erode';
SELECT * FROM students WHERE NOT city = 'Erode';
--GREATER THAN OR EQUAL TO OPERATOR
SELECT * FROM students WHERE age <= 18;
SELECT * FROM students WHERE age >= 18;
--CONTINUES RANGE OF VALUES
SELECT * FROM students WHERE age BETWEEN 18 AND 25;
--IN STATENENT
SELECT * FROM students WHERE age IN(18,21,23);
--TO FILTER NULL
SELECT * FROM students WHERE age ISNULL;

