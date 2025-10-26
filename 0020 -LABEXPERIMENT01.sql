-- Lab Experiment 01: Implementation of DDL Commands in SQL
-- STUDENT NAME: DEEKSHA
-- USN: 1RUA24BCA0020
-- SECTION: A

SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;
-- OUTPUT : [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]

-- 'root@localhost', 'RVU-PV-015', '8.4.6', '2025-08-18 06:06:49'

-- Scenario: University Course Management System
-- CREATE AND LOAD THE database DBLab001
-- Write your SQL query below Codespace:

CREATE DATABASE BCALAB;
USE BCALAB;
 
-- Task 1: Create the Students Table
-- Create a table to store information about students.
-- Include the following columns:
-- 1. StudentID (Primary Key)
-- 2. FirstName
-- 3. LastName
-- 4. Email (Unique Constraint)
-- 5. DateOfBirth

CREATE TABLE Students
( StudentID varchar(12) Primary key,
  firstname char(10),
  lastname char(3),
  email varchar(18),
  DOB int
);

desc Students;

-- Write your SQL query below Codespace:

DESC STUDENTS; -- [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]
-- OUTPUT : Disclaimer - This code is not the part of the SQL Code

/*'StudentID', 'varchar(12)', 'NO', 'PRI', NULL, ''
'firstname', 'char(10)', 'YES', '', NULL, ''
'lastname', 'char(3)', 'YES', '', NULL, ''
'email', 'varchar(18)', 'YES', '', NULL, ''
'DOB', 'int', 'YES', '', NULL, ''*/

-- Alter the table and 2 new columns

ALTER TABLE Students 
ADD( age int, gender char(5));

desc Students;

-- Modify a column data type

ALTER TABLE Students modify firstname char(5);
 
-- Rename a column
ALTER TABLE Students RENAME COLUMN firstname to surname;

desc Students;

-- Drop a column
ALTER TABLE Students DROP COLUMN gender;
 
desc Students;

-- Rename the table
ALTER TABLE Students RENAME to StudentDetails;
desc  StudentDetails;



-- Task 2: Create the Courses Table
-- Create a table to store information about courses.
-- Include the following columns:
-- - CourseID (Primary Key)
-- - CourseName
-- - Credits

-- Write your SQL query below Codespace:
CREATE TABLE course
( courseID varchar(6) primary key,
  coursename char(13),
  credits int);
desc course;

DESC Courses; -- [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]

-- OUTPUT :
 /*courseID', 'varchar(6)', 'NO', 'PRI', NULL, ''
'coursename', 'char(13)', 'YES', '', NULL, ''
'credits', 'int', 'YES', '', NULL, ''*/


-- Alter the table and 2 new columns
ALTER TABLE course
ADD (department char(15), classroom varchar(10));
desc course;

-- Modify a column data type
ALTER TABLE course modify department varchar(16);
desc course;

-- Rename a column
ALTER TABLE COURSE RENAME COLUMN CLASSROOM TO CLASS;
desc course;

-- Drop a column
ALTER TABLE COURSE DROP COLUMN CLASS;
desc course;

-- Rename the table
ALTER TABLE COURSE RENAME TO BCA;
desc BCA;

-- Task 3: Create the Enrollments Table
-- Create a table to store course enrollment information.
CREATE DATABASE ENROLLMENTS;
USE ENROLLMENTS;

-- Include the following columns:
-- - EnrollmentID (Primary Key)
-- - StudentID (Foreign Key referencing Students table)
-- - CourseID (Foreign Key referencing Courses table)
-- - EnrollmentDate

CREATE TABLE STUDENTDETAILS
( STUDENTID INT PRIMARY KEY, 
  STUDENTNAME VARCHAR(3)
);

CREATE TABLE BCA 
( CourseID VARCHAR(6) PRIMARY KEY,
  CourseName VARCHAR(50),
  Credits INT
);

-- Write your SQL query below Codespace:
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID VARCHAR(12),
    CourseID VARCHAR(6),
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES StudentDetails(StudentID),
    FOREIGN KEY (CourseID) REFERENCES COURSE(CourseID)
);

DESC ENROLLMENTS;

DESC ENROLLMENTS; -- [ [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ] ]
-- OUTPUT :
/*'EnrollmentID', 'int', 'NO', 'PRI', NULL, ''
'StudentID', 'varchar(12)', 'YES', 'MUL', NULL, ''
'CourseID', 'varchar(6)', 'YES', 'MUL', NULL, ''
'EnrollmentDate', 'date', 'YES', '', NULL, ''*/


-- Alter the table and 2 new columns
ALTER TABLE ENROLLMENTS
ADD( ENROLLMENTNAME CHAR(21), ENROLLMENTTIMINGS CHAR(15));

-- Modify a column data type
ALTER TABLE ENROLLMENTS MODIFY STUDENTID VARCHAR(22);
DESC ENROLLMENTS;

-- Rename a column
ALTER TABLE ENROLLMENTS RENAME COLUMN COURSEID TO COURSECODE;
DESC ENROLLMENTS;

-- Drop a column
ALTER TABLE ENROLLMENTS DROP COLUMN EnrollmentDate;
desc ENROLLMENTS;

-- Rename the table
ALTER TABLE ENROLLMENTS RENAME TO ENROLLMENTTABLE;
desc ENROLLMENTTABLE;

-- Task 4: Alter the Students Table

-- Add a column 'PhoneNumber' to store student contact numbers.
ALTER TABLE StudentDetails
ADD PhoneNumber VARCHAR(15);

DESC StudentDetails;

-- Write your SQL query below Codespace:

DESC STUDENTS; -- [[ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]]

/*'StudentID', 'varchar(12)', 'NO', 'PRI', NULL, ''
'surname', 'char(5)', 'YES', '', NULL, ''
'lastname', 'char(3)', 'YES', '', NULL, ''
'email', 'varchar(18)', 'YES', '', NULL, ''
'DOB', 'int', 'YES', '', NULL, ''
'age', 'int', 'YES', '', NULL, ''
'PhoneNumber', 'varchar(15)', 'YES', '', NULL, ''*/

-- Task 5: Modify the Courses Table
-- Change the data type of the 'Credits' column to DECIMAL.
-- Write your SQL query below Codespace:
ALTER TABLE COURSE
MODIFY Credits DECIMAL(4,2);
DESC COURSE;

-- Task 6: Drop Tables
DROP TABLE Enrollment;
DROP TABLE COURSE;

SHOW TABLES; -- Before dropping the table

-- Drop the 'Courses' and 'Enrollments' tables from the database.
-- Write your SQL query below Codespace:

SHOW TABLES; -- After dropping the table Enrollement and Course

-- End of Lab Experiment 01
-- Upload the Completed worksheet in the google classroom with file name USN _ LabExperiment01
