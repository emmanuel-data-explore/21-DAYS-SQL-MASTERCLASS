--1. MULTI COLUMN GROUPING 
/*
TO FIND WHICH STUDENT REGISTERED TO WHICH COURSE AND TOTAL AMOUNT OF FEE PAID BY EACH STUDENT 
*/
SELECT * FROM payments;

SELECT student_id, course_id, SUM(paid) FROM payments GROUP BY student_id, course_id ORDER BY student_id;

SELECT course_id, student_id, SUM(paid) FROM payments GROUP BY course_id, student_id ORDER BY course_id;

--2. HAVING CLAUSE
/*
WE WANT DETAILS OF STUDENTS WHO  HAVE REGISTERED TO ONLY ONE COURSE 
WE CANT USE WHERE IN THIS CASE SO WE SHOULD USE HAVING

FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY

WHERE - IT IS USED BEFORE GROUP / WE CANNOT USE ALIAS 
HAVING - IT IS USED AFTER GROUPING
*/
SELECT student_id, COUNT(DISTINCT(course_id)) AS total FROM payments WHERE total < 1 GROUP BY student_id HAVING COUNT(DISTINCT(course_id)) < 2 ORDER BY student_id; --TOTAL COLUMN DOESN'T EXIST

SELECT student_id, COUNT(DISTINCT(course_id)) AS total FROM payments GROUP BY student_id HAVING total < 2 ORDER BY student_id; --ERROR OCCURS BECAUSE total IS TEMPORARY COLUMN

SELECT student_id, COUNT(DISTINCT(course_id)) AS total FROM payments GROUP BY student_id HAVING COUNT(DISTINCT(course_id)) < 2 ORDER BY student_id;

SELECT student_id, COUNT(DISTINCT(course_id)) AS total FROM payments WHERE  GROUP BY student_id HAVING COUNT(DISTINCT(course_id)) < 2 ORDER BY student_id;

SELECT student_id, COUNT(DISTINCT(course_id)) AS total, paid FROM payments WHERE paid >= '12000' GROUP BY paid, student_id HAVING COUNT(DISTINCT(course_id)) < 2 ORDER BY student_id;

SELECT student_id, payment_time COUNT(DISTINCT(course_id)) AS total FROM payments WHERE EXTRACT(MONTH FROM payment_time) = 12 GROUP BY payment_time HAVING COUNT(DISTINCT(course_id)) < 2 ORDER BY student_id;


--3. CARTESIAN JOINT

/* ALL POSSIBLE COMBINATIONS  SOMETIME THE OUTPUT DATA CAN BE TRUE OR FALSE AND RELATED OR UNRELATED
I.E. {1,2,3} X {4,5,6} COMBINES LIKE THIS ALL POSSIBLE COMBINATION SO IT CAN BE ALSO  CALLED CREOSS JOINT
*/
SELECT * FROM students; --114 ROWS

SELECT * FROM payments; --50 ROWS

SELECT name, paid FROM students, payments; --57k ROWS

SELECT name, name FROM students, payments; --IT GIVES AN  OUTPUT BUT  PAYMENT DOESNT CONTAIN NAME COLUMN

SELECT student_id, student_id FROM payments, student2; --AMBIGUOUS ERROR SQL GETS CONFUSED ABOUT COLUMNS BECAUSE SAME NAMED COLUMNS CAUSES THE CONFUSION HERE

SELECT student_id, student_id FROM payments, student2; --AMBIGUOUS ERROR SQL GETS CONFUSED ABOUT COLUMNS BECAUSE SAME NAMED COLUMNS CAUSES THE CONFUSION HERE

SELECT PAYMENTS.student_id, STUDENT2.student_id FROM payments, student2; --JUST SPECIFY THE TABLE NAME NEAR THE COLUMN NAME LIKE payment.student_id
/*
NOW WE CAN SPECIFY EASILY WITH SHORCUT JUST BY WRITING SHORTCUT NAME WHILE SPECIFYING TABLE NAME AFTER FROM THEN TABLE NAME  THEN SHORT
*/
SELECT p.student_id, s2.student_id FROM payments p, student2 s2; -- WE CAN USE ALIAS ALSO

SELECT p.student_id AS pay_stu, s2.student_id AS stu_stu FROM payments p, student2 s2;

--METHOD 2 FOR CROSS / CARTESIAN JOIN USING SYNTAX
SELECT s.name, p.paid FROM students s CROSS JOIN payments p;

SELECT s.name, p.paid, c.fee FROM students s CROSS JOIN payments p CROSS JOIN course c;

--4. INNER JOIN
/* 
UNKIKE CARTESIAN JOINTS IT WILL NOT  GIVE ALL POSSIBLE JOINS IT ACTUALLY JOINS USING KEYS
QN. I WANT THE NAMES OF STUDENTS WHO PAID 15K IN A SINGLE TRANSACTION NOT JUST ID I WANT NAME ALSO WHICH IS FROM ANOTHER TABLE 
*/
SELECT * FROM payment2;

SELECT * FROM student2;

/*
student2 -> payments2 INNER  JOIN
student_id FROM student2- PRIMARY KEY
student_id FROM payment2- FOREIGN KEY
SYNTAX : FROM one_table INNER JOIN another_table ON the_key_from_one_table_is_equal_to_other
I.E. student_id = id BUT student_name != student_id 
*/
SELECT p2.student_id, s2.student_name, p2.paid FROM student2 s2 INNER JOIN payment2 p2 ON s2.student_id = p2.student_id WHERE paid > 15000;
