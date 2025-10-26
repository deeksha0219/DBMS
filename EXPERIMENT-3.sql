-- Lab Experiment 03: Implementation of different types of SQL functions.

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: DEEKSHA
-- USN: 1RUA24BCA0020
-- SECTION: A
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command
/*'root@localhost', 'RVU-PV-015', '8.4.6', '2025-09-08 06:04:01'*/

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- PreCoded Relational Schema and Instance.
-- -----------------------------------------------------------------------------------------------------------------------------------------
CREATE DATABASE EMPLOYEE_DETAILS;
USE EMPLOYEE_DETAILS;

-- 1. create a table named Employee with EmpID ,FirstName,LastName Salary BirthDate HireDate 
	CREATE TABLE EMPLOYEE
	(EMP_ID INT PRIMARY KEY,
     FIRSTNAME CHAR(28),
     LASTNAME CHAR(12),
     SALARY INT,
     BIRTHDATE DATE,
     HIREDATE DATE);
	 
     
-- 2. Insert 10 records to employee;
INSERT INTO EMPLOYEE( Emp_ID ,FirstName,LastName, Salary ,BirthDate,HireDate) VALUES
(001,'KRUNAL','PANDAY',2000000,'1992-02-16','2019-12-15'),
(002, 'ISHAN', 'KISHAN', 62000, '1990-09-22', '2012-07-15'),
(003, 'VIRAT', 'KOHLI', 48000, '1988-12-05', '2015-01-10'),
(004, 'CHINCHANA', 'K', 75000, '1992-03-18', '2018-06-25'),
(005, 'PREETHI', 'SURYAVAMSHI', 51000, '1987-11-30', '2011-09-05'),
(006, 'SUBHMAN', 'GILL', 67000, '1991-07-12', '2016-04-20'),
(007, 'HARDIK', 'PANDAY', 59000, '1986-02-28', '2013-08-30'),
(008, 'DINESH', 'KARTHIK', 72000, '1993-10-10', '2019-02-14'),
(009, 'RAJATH', 'PATTIDAR', 53000, '1989-05-25', '2014-11-01'),
(010, 'MOHOMMAD', 'SIRAJ', 64000, '1994-01-08', '2020-07-07');
DESC EMPLOYEE;


-- 3. create a table named Orders with OrderID , OrderDate, totalAmount, EmpID(foreign key)  
CREATE TABLE ORDERS(
ORDERID INT PRIMARY KEY,
ORDERSDATE DATE,
TOTALAMOUNT INT,
EMP_ID INT,
FOREIGN KEY (Emp_ID) REFERENCES EMPLOYEE(EMP_ID));



-- 4. Insert 10 records to Orders
INSERT INTO Orders (OrderID, ORDERSDATE, totalAmount, Emp_ID) VALUES
(1001, '2025-09-01', 2500.00, 001),
(1002, '2025-09-02', 1800.50, 002),
(1003, '2025-09-03', 3200.75, 003),
(1004, '2025-09-04', 1500.00, 004),
(1005, '2025-09-05', 2750.25, 005),
(1006, '2025-09-06', 4000.00, 006),
(1007, '2025-09-07', 2200.10, 007),
(1008, '2025-09-08', 3100.00, 008),
(1009, '2025-09-09', 1999.99, 009),
(1010, '2025-09-10', 2890.45, 010);
DESC ORDERS;


-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Print the Information of the Employee and Order Table. [ Hint: SELECT * FROM TABLENAME ]
SELECT * FROM EMPLOYEE;
SELECT * FROM ORDERS;

-- Write the SQL Query below this line.

/* '1', 'KRUNAL', 'PANDAY', '2000000', '1992-02-16', '2019-12-15'
'2', 'ISHAN', 'KISHAN', '62000', '1990-09-22', '2012-07-15'
'3', 'VIRAT', 'KOHLI', '48000', '1988-12-05', '2015-01-10'
'4', 'CHINCHANA', 'K', '75000', '1992-03-18', '2018-06-25'
'5', 'PREETHI', 'SURYAVAMSHI', '51000', '1987-11-30', '2011-09-05'
'6', 'SUBHMAN', 'GILL', '67000', '1991-07-12', '2016-04-20'
'7', 'HARDIK', 'PANDAY', '59000', '1986-02-28', '2013-08-30'
'8', 'DINESH', 'KARTHIK', '72000', '1993-10-10', '2019-02-14'
'9', 'RAJATH', 'PATTIDAR', '53000', '1989-05-25', '2014-11-01'
'10', 'MOHOMMAD', 'SIRAJ', '64000', '1994-01-08', '2020-07-07' */

 /* '1001', '2025-09-01', '2500', '1'
'1002', '2025-09-02', '1801', '2'
'1003', '2025-09-03', '3201', '3'
'1004', '2025-09-04', '1500', '4'
'1005', '2025-09-05', '2750', '5'
'1006', '2025-09-06', '4000', '6'
'1007', '2025-09-07', '2200', '7'
'1008', '2025-09-08', '3100', '8'
'1009', '2025-09-09', '2000', '9'
'1010', '2025-09-10', '2890', '10' */


-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Number Functions Section
-- ------------------------------------------------------------
/* a. Round Salaries: Round employee salaries to nearest integer */
SELECT ROUND(SALARY) AS ROUNDEDSALARY FROM EMPLOYEE;

-- Output: 
/* '2000000'
'62000'
'48000'
'75000'
'51000'
'67000'
'59000'
'72000'
'53000'
'64000' */


/* b. Absolute Values: Show absolute values of salaries */
SELECT ABS(SALARY) AS ABSOLUTESALARY FROM EMPLOYEE;

-- Output: 
/*'2000000'
'62000'
'48000'
'75000'
'51000'
'67000'
'59000'
'72000'
'53000'
'64000'*/


/* c. Ceiling Values: Get ceiling values of order amounts */
SELECT CEIL(SALARY) AS CEILINGSALARY FROM EMPLOYEE;

-- Output: 
/*'2000000'
'62000'
'48000'
'75000'
'51000'
'67000'
'59000'
'72000'
'53000'
'64000'*/

-- ------------------------------------------------------------
-- Aggregate Functions Section
-- ------------------------------------------------------------
/* a. Count of Employees: Find total number of employees */
SELECT COUNT(*) AS TOTALEMPLOYEE FROM EMPLOYEE;  

-- Output: 
/*'10'*/

/* b. Sum of Salaries: Calculate total salary expense */
SELECT SUM(SALARY) AS SALARYEXPENSES FROM EMPLOYEE;  

-- Output: 
/*'2551000'*/

/* c. Average Order Amount: Find average order value */
SELECT AVG(TOTALAMOUNT) AS AVERAGEVALUE FROM ORDERS;  

-- Output: 
/*'2594.2000'*/


/* d. Max/Min Salary: Find highest and lowest salaries */
SELECT MIN(SALARY), MAX(SALARY) HIGHLOWSALARY FROM EMPLOYEE;  

-- Output: 
/*'48000', '2000000'*/

-- ------------------------------------------------------------
-- Character Functions Section
-- ------------------------------------------------------------
/* a. Case Conversion: Show names in uppercase and lowercase */
SELECT UPPER(FIRSTNAME) AS UPPERFIRSTNAME, LOWER(LASTNAME) AS LOWERLASTNAME FROM EMPLOYEE;  

-- Output: 
/*'KRUNAL', 'panday'
'ISHAN', 'kishan'
'VIRAT', 'kohli'
'CHINCHANA', 'k'
'PREETHI', 'suryavamshi'
'SUBHMAN', 'gill'
'HARDIK', 'panday'
'DINESH', 'karthik'
'RAJATH', 'pattidar'
'MOHOMMAD', 'siraj'*/

/* b. Concatenate Names: Create full names */
SELECT CONCAT(FIRSTNAME , LASTNAME) AS FULLNAME FROM EMPLOYEE;  

-- Output: 
/*'KRUNALPANDAY'
'ISHANKISHAN'
'VIRATKOHLI'
'CHINCHANAK'
'PREETHISURYAVAMSHI'
'SUBHMANGILL'
'HARDIKPANDAY'
'DINESHKARTHIK'
'RAJATHPATTIDAR'
'MOHOMMADSIRAJ'*/


/* c. Extract Substring: Get first 3 characters of first names */
SELECT SUBSTR(FIRSTNAME,1,3) FROM EMPLOYEE;

-- Output: 
/*'KRU'
'ISH'
'VIR'
'CHI'
'PRE'
'SUB'
'HAR'
'DIN'
'RAJ'
'MOH'*/

-- ------------------------------------------------------------
-- Conversion Functions Section
-- ------------------------------------------------------------
/* Convert String to Date: Convert text to DATE type */
SELECT CAST(ORDERSDATE AS CHAR) AS CONVERTEDDATE FROM ORDERS;

-- Output: 
/*'2025-09-01'
'2025-09-02'
'2025-09-03'
'2025-09-04'
'2025-09-05'
'2025-09-06'
'2025-09-07'
'2025-09-08'
'2025-09-09'
'2025-09-10'*/

-- ------------------------------------------------------------
-- Date Functions Section
-- ------------------------------------------------------------
/* a. Current Date/Time: Get current timestamp */
SELECT NOW();

-- Output: 
/*'2025-09-08 07:32:55'*/

/* b. Extract Year: Get year from order dates */
SELECT EXTRACT(YEAR FROM ORDERSDATE)AS ORDERYEAR FROM ORDERS;

-- Output: 
/*'2025'
'2025'
'2025'
'2025'
'2025'
'2025'
'2025'
'2025'
'2025'
'2025'*/

/* c. Add Months: Add 3 months to order dates */
SELECT DATE_ADD(ORDERID, INTERVAL 3 MONTH) AS FINALMONTH FROM ORDERS;

-- Output: 
/*'2001-01-01'
'2001-01-02'
'2001-01-03'
'2001-01-04'
'2001-01-05'
'2001-01-06'
'2001-01-07'
'2001-01-08'
'2001-01-09'
'2001-01-10'*/

/* d. Days Since Order: Calculate days between order date and now */
SELECT ORDERID, DATEDIFF(ORDERSDATE,  NOW()) AS DAYSSINCEORDER FROM ORDERS;

-- Output: 
/*'1001', '-7'
'1002', '-6'
'1003', '-5'
'1004', '-4'
'1005', '-3'
'1006', '-2'
'1007', '-1'
'1008', '0'
'1009', '1'
'1010', '2'*/

-- END of the Task -- 