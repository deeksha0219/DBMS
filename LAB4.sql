-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Lab Experiment 02: Program 02 - Implementation of DML Commands in SQL ( INSERT , SELECT, UPDATE and DELETE )
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: 
-- USN: 
-- SECTION: 
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command

/*'root@localhost', 'RVU-PV-015', '8.4.6', '2025-09-01 05:59:41'*/


-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Scenario: You are managing a database for a library with two tables: Books and Members.
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Task 01: Create Tables [ Check the below mentioned Instructions:
-- Create the Books and Members tables with the specified structure.
-- Books Table and Member Table : 
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task with the Instructed Column in the session 

CREATE DATABASE LIBRARY;
USE LIBRARY;

CREATE TABLE BOOKS
( ID INT,
  NAME CHAR(39),
  PRICE FLOAT);
  
DESC BOOKS;
CREATE TABLE MEMBERS
( ID INT, 
  NAME CHAR(23),
  NO_OF_BOOKS INT);
  
DESC MEMBERS;

-- Paste the Output below for the given command ( DESC TableName;) 

/*'ID', 'int', 'YES', '', NULL, ''
'NAME', 'char(39)', 'YES', '', NULL, ''
'PRICE', 'float', 'YES', '', NULL, ''*/

/*'ID', 'int', 'YES', '', NULL, ''
'NAME', 'char(23)', 'YES', '', NULL, ''
'NO_OF_BOOKS', 'int', 'YES', '', NULL, ''*/
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 02: Insert a New Book
-- Instructions: Insert a book titled "1984_The Black Swan" by George Orwell (published in 1949) with 04 available copies and 10 Total copies. 
-- Populate other fields as needed.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.
INSERT INTO BOOKS VALUES('1', 'THE_BLACK_SWAN','400.25');
INSERT INTO BOOKS VALUES('2', 'HARRY_POTTER_AND_THE_CHAMBER_OF_SECRETS','356.15');
INSERT INTO BOOKS VALUES('2', 'THE MONK','256.15');

SELECT*FROM BOOKS;






-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).

/*'1', 'THE_BLACK_SWAN', '400.25'
'1', 'THE_BLACK_SWAN', '400.25'
'2', 'HARRY_POTTER_AND_THE_CHAMBER_OF_SECRETS', '356.15'
'2', 'THE MONK', '256.15'*/
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 03: Add New Members
-- Instructions: Insert two members: David Lee (Platinum, joined 2024-04-15) and Emma Wilson (Silver, joined 2024-05-22).
-- Populate other fields as needed.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.

ALTER TABLE BOOKS 
ADD( DUEDATE VARCHAR(23), EXTRACHARGES INT);
DESC BOOKS;




-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).

/*'ID', 'int', 'YES', '', NULL, ''
'NAME', 'char(39)', 'YES', '', NULL, ''
'PRICE', 'float', 'YES', '', NULL, ''
'DUE_DATE', 'varchar(23)', 'YES', '', NULL, ''
'DUEDATE', 'varchar(23)', 'YES', '', NULL, ''
'EXTRACHARGES', 'varchar(3)', 'YES', '', NULL, ''
*/
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 04: Update Book Details 
-- Instructions: The library acquired 2 additional copies of "1984_The Black Swan". Update the Books table.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.

UPDATE BOOKS SET EXTRACHARGES ='2';
SELECT*FROM BOOKS;

-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).

/*'1', 'THE_BLACK_SWAN', '400.25', NULL, NULL, '2'
'1', 'THE_BLACK_SWAN', '400.25', NULL, NULL, '2'
'2', 'HARRY_POTTER_AND_THE_CHAMBER_OF_SECRETS', '356.15', NULL, NULL, '2'
'2', 'THE MONK', '256.15', NULL, NULL, '2'
*/
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 05: Modify a Member's Information
-- Instructions: Update a member's membership type. Emma Wilson has upgraded her membership from 'Silver' to 'Gold'.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.








-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 06: Remove a Member
-- Instructions: Delete David Lee’s record from the Members table.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.








-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 09: Borrowing Table 
-- Instructions: Create a Borrowing table with foreign keys referencing Books and Members.
-- Subtask 1: Borrow a Book
-- Scenario:Emma Wilson (member_id = 2) borrows the book "The Catcher in the Rye" (book_id = 102) on 2024-06-01. Insert this record into the Borrowing table.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.








-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 10: Find the name of Borrower who book = 102 [ Advance and Optional ]
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.








-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Final Task 00: ER Diagram - Instructions:
-- Draw an ER diagram for the library database. Additional Upload the scanned copy of the created ER Daigram in the Google Classroom.



-- END of the Task -- 
