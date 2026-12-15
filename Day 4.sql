--1. CONCATINATE OPERATION
SELECT CONCAT('HELLO', 'WORLD');
SELECT CONCAT('HELLO', ' ', 'WORLD'); --ADDED SPACES

SELECT CONCAT(name, ' ', age, ' ', city, ' ')
FROM students; --NAME AGE CITY COMBINED AS A SEPERATE CELL

SELECT name, age, city,
       CONCAT(name, ' ', age, ' ', city, ' ')
FROM students; --ALL CELLS AND THEN A SEPERATE CELL

SELECT name, age, city,
       CONCAT(name, ' ', age, ' ', city, ' ') AS DETAILS
FROM students; --GAVE A NAME TO THE COLUMN USING ALIAS

--2. CONCATINATE WITH SPACES
SELECT CONCAT_WS(' ', name, age, city)
FROM students; --USED A SEPERATOR AS A SPACE

SELECT CONCAT_WS('-', name, age, city)
FROM students; --USED A SEPERATOR HIFEN

--3. FORMATTING A STRING
/* IT DOESNT CREATE NEW VARIABLE TO DISPLAY A STRING BUT IT IS USES %S, %I TO DISPLAY IN PARTICULAR POSITION LIKE printf
   BUT THE TWIST HERE IS WE CANNOT FORMAT A NULL VALUE DIRECTLY BUT WE HAVE TO USE COALESCE KEYWORD */
SELECT FORMAT('%s %s %s', name, age, city)
FROM students;

SELECT FORMAT('%s %s %s', name, COALESCE(age, 0), city)
FROM students; --NULL VALUE

SELECT FORMAT('His name is %s, City is %s, Age is %s', name, city, age) AS DETAILS
FROM students;

SELECT FORMAT('%s is %s years old', name, age)
FROM students;

--4. TO CHAR
/* CHANGING NUMBERS AND DATE INTO AN EASY READABLE AND CONVENIENT FORMAT FOR EXAMPLE CHANGING YYYY-MM-DD INTO DD/MM/YYYY */
SELECT joined_date
FROM students
WHERE joined_date IS NOT NULL;

SELECT joined_date,
       TO_CHAR(joined_date, 'DD-MM-YYYY')
FROM students
WHERE joined_date IS NOT NULL; --IN STANDARD FORMAT

SELECT joined_date,
       TO_CHAR(joined_date, 'DAY-MON-YYYY')
FROM students
WHERE joined_date IS NOT NULL; --IN DAY MON NAMES

--5. UPPER & LOWER OPERATION USED WHEN FILTERATION ACTUAL CASE IS UNKNOWN OR CASE CHANGED
SELECT UPPER(name), LOWER(name)
FROM students;

SELECT UPPER(name)
FROM students
WHERE UPPER(name) = 'RAVI';

--6. SUBSTRING
SELECT id, SUBSTRING(name, 1, 4)
FROM students; --FIRST 4 LETTERS OF NAME

SELECT id, name, SUBSTRING(name, 1, 3) AS SHORT_NAME
FROM students;

SELECT gmail, SUBSTRING(gmail, 1, 5)
FROM students; --FIRST 5 LETTERS OF GMAIL

SELECT city, SUBSTRING(city, 1, 3)
FROM students; --FIRST 3 LETTERS OF CITY

SELECT age, SUBSTRING(age::TEXT, 1, 1)
FROM students; --FIRST DIGIT OF AGE

--7. POSITION (gives the specified position of the specified substring within a string)
SELECT name, POSITION(' ' IN name)
FROM students; --SPACE POSITION IN NAME

SELECT gmail, POSITION('@' IN gmail)
FROM students; --@ POSITION IN GMAIL

SELECT city, POSITION('a' IN LOWER(city))
FROM students; --'a' POSITION IN CITY

SELECT gmail, SUBSTRING(gmail, POSITION('@' IN gmail) + 1) AS DOMAIN
FROM students; --DOMAIN AFTER @

SELECT gmail, SUBSTRING(gmail, 1, POSITION('@' IN gmail) - 1) AS USERNAME
FROM students; --USERNAME BEFORE @

SELECT name, SUBSTRING(name, POSITION(' ' IN name) + 1)
FROM students; --LAST NAME AFTER SPACE
