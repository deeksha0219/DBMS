CREATE DATABASE SCHOOLL;
USE SCHOOLL;

CREATE TABLE STUDENTS
( StudentID int PRIMARY KEY,
  FirstName char(75),
  LastName char(48),
  DOB date,
  Class varchar(74),
  Marks int,
  City char(59));
  
  DESC STUDENTS;
  
  
CREATE TABLE TEACHER
( TeacherID int PRIMARY KEY,
  FirstName char(65),
  LastName char(34),
  Subject char(29),
  HireDate date,
  Salary float);
  
  DESC TEACHER;
  
CREATE TABLE COURSES
( CourseID int PRIMARY KEY,
  CourseName char(65),
  Credits int);
  
  DESC COURSES;
  
  
CREATE TABLE ENROLLMENT
( EnrollID int PRIMARY KEY,
  StudentID int,
  CourseID int,
  Grade char(3),
  FOREIGN KEY (StudentID) REFERENCES STUDENTS(StudentID),
  FOREIGN KEY (CourseID) REFERENCES COURSES(CourseID);
  
  DESC ENROLLMENT;
  
-- Display the details  of all students.
INSERT INTO Students (StudentID, FirstName, LastName, DATEOFBIRTH, Class, Marks, City) VALUES
(101, 'VIRAT', 'KOHLI', '2008-05-12', 10, 89, 'Bengaluru'),
(102, 'SACHIN', 'TENDULKAR', '2007-11-23', 12, 92, 'Mumbai'),
(103, 'CHINCHANA', 'Iyer', '2009-02-18', 9, 85, 'Chennai'),
(104, 'KISHAN', 'D', '2008-08-30', 10, 78, 'Ahmedabad'),
(105, 'RAHHUL', 'K L', '2007-07-07', 12, 95, 'Kochi');
  
SELECT * FROM STUDENTS;

INSERT INTO TEACHER (TeacherID, FirstName, LastName, Subject , HireDate, Salary)
VALUES
('1', 'Neha', 'Verma', 'Mathematics', '2015-06-12', 55000),
('2', 'Raj', 'Malhotra', 'Physics', '2013-09-01', 60000),
('3', 'Anjali', 'Desai', 'Chemistry', '2016-01-20', 58000),
('4', 'Vikram', 'Singh', 'English', '2018-03-15', 62000),
('5', 'Priya', 'Nair', 'Computer Science', '2020-07-10', 57000);

SELECT * FROM TEACHER;

INSERT INTO COURSES (CourseID, CourseName, Credits) VALUES
('1', 'Maths', 3),
('2', 'Physics', 4),
('3', 'Chemistry', 4),
('4', 'English', 3),
('5', 'Programming', 5);

SELECT * FROM COURSES;

INSERT INTO Enrollment (EnrollID, StudentID, CourseID, Grade) VALUES
('1', 101, '1', 'A'),
('2', 102, '2', 'B'),
('3', 103, '3', 'A'),
('4', 104, '4', 'C'),
('5', 105, '5', 'A');

SELECT * FROM Enrollment;

-- Show the  last 3 characters of course names.
SELECT SUBSTR(CourseName, LENGTH(CourseName) - 2,3) from COURSES;

-- OUTPUT:
/*# SUBSTR(CourseName, LENGTH(CourseName) - 2,3)
'ths'
'ics'
'try'
'ish'
'ing' */

-- Concatenate FirstName and LastName of teachers as fullname:
SELECT CONCAT(FirstName,LastName) AS FULLNAME FROM TEACHER;

-- OUTPUT:
/*# FULLNAME
'NehaVerma', 
'RajMalhotra',
'AnjaliDesai', 
'VikramSingh',
'PriyaNair'*/

-- Find the length of each student’s name
SELECT LENGTH(FirstName) FROM STUDENTS;

-- OUTPUT:
/*# LENGTH(FirstName)
'5'
'6'
'9'
'6'
'6'*/

-- Replace the word "Maths" with "Mathematics" in the Course table. (use REPLACE function)
UPDATE COURSES SET CourseName = REPLACE(CourseName, 'Maths', 'Mathematics');
SELECT * FROM COURSES;

-- OUTPUT:
/*# CourseID, CourseName, Credits
'1', 'Mathematics', '3'
'2', 'Physics', '4'
'3', 'Chemistry', '4'
'4', 'English', '3'
'5', 'Programming', '5' */


-- Find the absolute difference between maximum and minimum marks.
SELECT ABS(MAX(Marks) - MIN(Marks)) AS ABSOLUTEDIFFERENCE FROM STUDENTS;

-- OUTPUT:
/*# ABSOLUTEDIFFERENCE
'25' */

-- Round off teachers’ salaries to the nearest thousand.
SELECT ROUND(Salary, -3) AS ROUNDEDSALARY FROM TEACHER; 

-- OUTPUT:
/*# ROUNDEDSALARY
'55000'
'60000'
'58000'
'62000'
'57000' */

-- Show the square root of each course credit.
SELECT SQRT(Credits) AS CREDITSQUARE FROM COURSE;

-- OUTPUT:
/*# CREDITSQUARE
'2'
'1.7320508075688772'
'2'
'1.4142135623730951'
'1.7320508075688772' */

-- Display students’ marks along with ceiling and floor values.
SELECT CEIL(Marks) AS CEILINGMARKS, FLOOR(Marks) AS FLOORMARKS FROM STUDENTS;

-- OUTPUT:
/*# CEILINGMARKS, FLOORMARKS
'88',            '88'
'92',            '92'
'76',            '76'
'81',            '81'
'67',            '67' */

-- Find the modulus of total marks divided by 5.
SELECT MOD(SUM(Marks), 5) AS MODTOTALMARKS FROM STUDENTS;

-- OUTPUT:
/*# MODTOTALMARKS
'4' */

-- Display the current date and time.
SELECT NOW();

-- OUTPUT:
/*# NOW()
'2025-09-10 20:21:16' */

-- Show the year and month of hire for all teachers.
SELECT YEAR(HireDate) AS HIREYEAR, MONTH(HireDate) AS HIREMONTH FROM TEACHER;

-- OUTPUT:
/*# HIREYEAR, HIREMONTH
2015,           '6'
2016,           '8'
2018,           '1'
2014,           '11'
2017,           '3' */

-- List students who were born in January. 
SELECT MONTH(DateOfBirth = 01) AS JANUARY FROM STUDENTS;

-- OUTPUT:
/* # JANUARY
'0'
'0'
'0'
'0'
'0'*/

-- Find the difference in days between today and a teacher’s HireDate. 
SELECT DATEDIFF('2025-09-10' , HireDate) AS DATEDIFFERENCE FROM TEACHER;

-- OUTPUT:
/*# DATEDIFFERENCE
'3743'
'3308'
'2800'
'3962'
'3091' */

-- Find the total number of students in the school.
SELECT COUNT(*) AS TOTALSTUDENTS FROM STUDENTS;

-- OUTPUT:
/*# TOTALSTUDENTS
'5' */

-- Calculate the average salary of teachers.
SELECT AVG(Salary) AS AVGSALARY FROM TEACHER;

-- OUTPUT:
/* # AVGSALARY
'58400' */

-- Find the highest and lowest marks in the Student table.
SELECT MAX(Marks) AS HIGHEST, MIN(Marks) AS LOWEST FROM STUDENTS;
-- OUTPUT:
/* # HIGHLOWMARKS
'1' */