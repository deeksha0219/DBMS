CREATE DATABASE MARKSCARD;
USE MARKSCARD;

CREATE TABLE MARKSCARD (
StudentID INT PRIMARY KEY,
name varchar(20),
subject varchar(35),
marks int);

DESC MARKSCARD;

-- OUTPUT: 
/*'StudentID', 'int', 'NO', 'PRI', NULL, ''
'name', 'varchar(20)', 'YES', '', NULL, ''
'subject', 'varchar(35)', 'YES', '', NULL, ''
'marks', 'int', 'YES', '', NULL, ''*/


INSERT INTO MARKSCARD (studentID, name, subject, marks) VALUES
(1, 'Rohith', 'math', 88),
(2, 'Krunal', 'social', 92),
(3, 'ABD', 'english', 76),
(4, 'Virat', 'physics', 81),
(5, 'Hardik', 'science', 67),
(6, 'Maxwell', 'robotics', 92),
(7, 'Padikkal', 'kannada', 99),
(8, 'Dulquer', 'fintech' , 69),
(9, 'Kishan', 'biology' , 97),
(10, 'Gill', 'chemistry' , 89);

SELECT * FROM MARKSCARD;

-- OUTPUT:-
/*'1', 'Rohith', 'math', '88'
'2', 'Krunal', 'social', '92'
'3', 'ABD', 'english', '76'
'4', 'Virat', 'physics', '81'
'5', 'Hardik', 'science', '67'
'6', 'Maxwell', 'robotics', '92'
'7', 'Padikkal', 'kannada', '99'
'8', 'Dulquer', 'fintech', '69'
'9', 'Kishan', 'biology', '97'
'10', 'Gill', 'chemistry', '89'
*/

ALTER TABLE MARKSCARD
ADD(Grade varchar(34));

DESC MARKSCARD;

-- OUTPUT:-
/*'subject', 'varchar(35)', 'YES', '', NULL, ''
'StudentID', 'int', 'NO', 'PRI', NULL, ''
'name', 'varchar(20)', 'YES', '', NULL, ''
'marks', 'int', 'YES', '', NULL, ''
'Grade', 'varchar(34)', 'YES', '', NULL, ''
*/

ALTER TABLE MARKSCARD MODIFY MARKS FLOAT;
DESC MARKSCARD;

-- OUTPUT:-
/*'StudentID', 'int', 'NO', 'PRI', NULL, ''
'name', 'varchar(20)', 'YES', '', NULL, ''
'subject', 'varchar(35)', 'YES', '', NULL, ''
'MARKS', 'float', 'YES', '', NULL, ''
'Grade', 'varchar(34)', 'YES', '', NULL, ''*/

ALTER TABLE MarksCard
DROP COLUMN Grade;

DESC MARKSCARD;

-- OUTPUT:-
/*'StudentID', 'int', 'NO', 'PRI', NULL, ''
'name', 'varchar(20)', 'YES', '', NULL, ''
'subject', 'varchar(35)', 'YES', '', NULL, ''
'MARKS', 'float', 'YES', '', NULL, ''*/