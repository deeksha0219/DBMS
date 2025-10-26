-- Lab Experiment 01: Implementation of DDL Commands in SQL for the given scenarios
-- STUDENT NAME: DEEKSHA
-- USN: 1RUA24BCA0020
-- SECTION: A

SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;
-- OUTPUT : [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]
/*'root@localhost', 'LAPTOP-HEIE12DV', '8.4.6', '2025-08-25 19:06:14'*/

-- Scenario: College Student Management System

-- CREATE AND LOAD THE database
-- Write your SQL query below Codespace:
CREATE DATABASE COLLEGE;
USE COLLEGE;

-- Task 1: Create the Tables under this system (min 5 tables)
  -- Table 01: Departments ( DepartmentID, DepartmentName, HOD,ContactEmail,PhoneNumber,Location )
  -- Table 02: Course (CourseID, CourseName,Credits,DepartmentID,Duration,Fee )
  -- Table 03: Students (StudentID,FirstName,LastName,Email,DateOfBirth,CourseID)
  -- Table 04: Faculty FacultyID,FacultyName,DepartmentID,Qualification,Email,PhoneNumber)
  -- Table 05: Enrollments (  EnrollmentID,StudentID,CourseID,Semester,Year,Grade)
-- Specify the Key (Primary and Foreign) for each table while creating


-- Write your SQL query below Codespace:
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName CHAR(20),
    LastName CHAR(19),
    DOB DATE,
    Email VARCHAR(10),
    CourceID varchar(23)
);
DESC Students;

CREATE TABLE Department (
	DepartmentID INT Primary key, 
    DepartmentName char(21),
    HOD varchar(15),
    ContactEmail varchar(23),
    PhoneNumber INT,
    Location varchar(18)
);
desc Department;

CREATE TABLE Course (
	CourseID INT Primary Key,
    CourseName char (17),
    Credits int,
    DepartmentID varchar(29),
    Duration int,
    Fee float
);
desc Course;

CREATE TABLE Faculty (
	FacultyID int primary key,
    FacultyName char(30),
    DepartmentID varchar(28),
    Qualification varchar(37),
    Email varchar(26),
    PhoneNumber int);
    
desc Faculty;

CREATE TABLE Enrollments (
	EnrollmentID int primary key,
    StudentID varchar(27),
    CourseID varchar(38),
    Semester int,
    Year date,
    Grade varchar(8)
);
desc Enrollments;

-- [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]
-- OUTPUT : Disclaimer - This code is not the part of the SQL Code

/*'StudentID', 'int', 'NO', 'PRI', NULL, ''
'FirstName', 'char(20)', 'YES', '', NULL, ''
'LastName', 'char(19)', 'YES', '', NULL, ''
'DOB', 'date', 'YES', '', NULL, ''
'Email', 'varchar(10)', 'YES', '', NULL, ''
'CourceID', 'varchar(23)', 'YES', '', NULL, ''

'DepartmentID', 'int', 'NO', 'PRI', NULL, ''
'DepartmentName', 'char(21)', 'YES', '', NULL, ''
'HOD', 'varchar(15)', 'YES', '', NULL, ''
'ContactEmail', 'varchar(23)', 'YES', '', NULL, ''
'PhoneNumber', 'int', 'YES', '', NULL, ''
'Location', 'varchar(18)', 'YES', '', NULL, ''

'CourseID', 'int', 'NO', 'PRI', NULL, ''
'CourseName', 'char(17)', 'YES', '', NULL, ''
'Credits', 'int', 'YES', '', NULL, ''
'DepartmentID', 'varchar(29)', 'YES', '', NULL, ''
'Duration', 'int', 'YES', '', NULL, ''
'Fee', 'float', 'YES', '', NULL, ''

'FacultyID', 'int', 'NO', 'PRI', NULL, ''
'FacultyName', 'char(30)', 'YES', '', NULL, ''
'DepartmentID', 'varchar(28)', 'YES', '', NULL, ''
'Qualification', 'varchar(37)', 'YES', '', NULL, ''
'Email', 'varchar(26)', 'YES', '', NULL, ''
'PhoneNumber', 'int', 'YES', '', NULL, ''

'EnrollmentID', 'int', 'NO', 'PRI', NULL, ''
'StudentID', 'varchar(27)', 'YES', '', NULL, ''
'CourseID', 'varchar(38)', 'YES', '', NULL, ''
'Semester', 'int', 'YES', '', NULL, ''
'Year', 'date', 'YES', '', NULL, ''
'Grade', 'varchar(8)', 'YES', '', NULL, ''*/

--  describe the structure of each table and copy paste the Output 

-- Perform the following operations on the each of the tables
-- 01: add 2 new columns for each table
ALTER TABLE Students
ADD ( AdharNumber int , age int);
desc Students;

ALTER TABLE Department
ADD( DepartmentWebsite varchar(28),  DepartmentType VARCHAR(20));
DESC Department;

ALTER TABLE Course
ADD ( CourseSpecalization varchar(28), CourseLevel varchar(15));
desc Course;

ALTER TABLE Faculty
ADD (Course char(37), timetable varchar (281));
desc Faculty;

ALTER TABLE Enrollments
ADD ( EnrollmentStatus VARCHAR(12), Review varchar(27));
desc Enrollments;


-- 02: Modify the existing column from each table
ALTER TABLE Students MODIFY Email varchar(28);
desc Students;

ALTER TABLE Department MODIFY DepartmentName VARCHAR(50);
DESC Department;

ALTER TABLE Course MODIFY Duration VARCHAR(10);
desc Course;

ALTER TABLE Faculty MODIFY FacultyName char(16);
desc Faculty;

ALTER TABLE Enrollments MODIFY EnrollmentID varchar(27);
desc Enrollments;

-- 03 change the datatypes
ALTER TABLE Course MODIFY CourseName VARCHAR(100);
desc Course;

-- 04: Rename a column
ALTER TABLE Students RENAME COLUMN firstname to surname;
desc Students;

-- 05: Drop a column
ALTER TABLE Students DROP COLUMN age;
desc Students;

-- 06: Rename the table
ALTER TABLE Students RENAME to StudentDetails;

-- 07: describe the structure of the new table
desc StudentsDetails;

/*  Additional set of questions 
--1 Add a new column Address (VARCHAR(100)) to the Students table.

ALTER TABLE Students
ADD(Address VARCHAR(100);
DESC Students; 

--2 Add a column Gender (CHAR(1)) to the Students table.
ALTER TABLE Students
ADD ( Gender (CHAR(1));
DESC Students;

--3 Add a column JoiningDate (DATE) to the Faculty table.
ALTER TABLE Faculty
ADD (JoiningDate (DATE));
desc faculty;

--4 Modify the column CourseName in the Courses table to increase its size from VARCHAR(50) to VARCHAR(100).
ALTER TABLE Course Modify CourseName VARCHAR(100);
desc Course;

--5 Modify the column Location in the Departments table to VARCHAR(80).
ALTER TABLE Departments Modify Location VARCHAR(80);
desc departments;

--6 Rename the column Qualification in the Faculty table to Degree.
ALTER TABLE Faculty Rename Qualification to Degree;
desc faculty;


--7 Rename the table Faculty to Teachers.
ALTER TABLE Faculty rename to Teachers;
desc Teachers;

--8 Drop the column PhoneNumber from the Departments table.
ALTER TABLE Departments DROP Column PhoneNumber;
desc departments;

--9 Drop the column Email from the Students table.
ALTER TABLE students DROP Column email;
desc Students;

--10 Drop the column Duration from the Courses table.
ALTER TABLE Course DROP Column Duration;
desc Course;
*/

SHOW TABLES; -- Before dropping the table
-- Drop the 'Courses' and 'Enrollments' tables from the database.
-- Write your SQL query below Codespace:
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Enrollments;

SHOW TABLES; -- After dropping the table Enrollement and Course

-- Note: Perform the specified operations on all the 5 tables in the system
-- End of Lab Experiment 01
-- Upload the Completed worksheet in the google classroom with file name USN _ LabScenario01
