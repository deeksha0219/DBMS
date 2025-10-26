-- Lab Experiment 08: Implementation of Procedure ( insert, update and delete)
-- STUDENT NAME: DEEKSHA
-- USN: 1RUA24BCA0020
-- SECTION: A

SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;
-- OUTPUT : [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]

-- Scenario: Employee Management System
-- CREATE AND LOAD THE database DBLab008
-- Write your SQL query below Codespace:

CREATE DATABASE EMPLOYEEMANAGENENT;
USE EMPLOYEEMANAGENENT;

-- Task 1: Create the Employee Table
-- Create a table to store information about Employee.
-- Include the following columns:
 --   empid INT PRIMARY KEY,
   -- empname VARCHAR(50),
   -- age INT,
   -- salary DECIMAL(10,2),
   -- designation VARCHAR(30),
   -- address VARCHAR(100),
   -- date_of_join DATE
-- Write your SQL query below Codespace:
CREATE TABLE EMPLOYEES
(emp_id INT PRIMARY KEY,
 emp_name VARCHAR(50),
 age INT,
 salary DECIMAL(10,2),
 designation VARCHAR(30),
 address VARCHAR(100),
 join_date DATE);

-- DESCRIBE THE SCHEMA -- [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]
 DESC EMPLOYEES;
 
-- OUTPUT : Disclaimer - This code is not the part of the SQL Code
/*'emp_id', 'int', 'NO', 'PRI', NULL, ''
'emp_name', 'varchar(50)', 'YES', '', NULL, ''
'age', 'int', 'YES', '', NULL, ''
'salary', 'decimal(10,2)', 'YES', '', NULL, ''
'designation', 'varchar(30)', 'YES', '', NULL, ''
'address', 'varchar(100)', 'YES', '', NULL, ''
'join_date', 'date', 'YES', '', NULL, ''*/


-- insert 10 records to the table 
-- Write your SQL query below Codespace:
INSERT INTO employees (emp_id, emp_name, age, salary, designation, address, join_date) VALUES
(101, 'Amit Sharma', 29, 55000.00, 'Software Engineer', 'Bangalore', '2022-03-15'),
(102, 'Priya Verma', 34, 72000.50, 'Project Manager', 'Mumbai ', '2021-07-01'),
(103, 'Rahul Mehta', 26, 48000.75, 'QA Analyst', 'Pune ', '2023-01-10'),
(104, 'Sneha Reddy', 31, 61000.00, 'Business Analyst', 'Hyderabad ', '2020-11-20'),
(105, 'Karan Singh', 38, 85000.00, 'Tech Lead', 'Delhi ', '2019-06-05'),
(106, 'Neha Joshi', 27, 53000.25, 'UI/UX Designer', 'Chennai ', '2022-09-12'),
(107, 'Vikram Das', 30, 60000.00, 'DevOps Engineer', 'Kolkata', '2021-04-18'),
(108, 'Ritu Malhotra', 33, 75000.00, 'HR Manager', 'Jaipur', '2020-02-25'),
(109, 'Arjun Nair', 28, 58000.00, 'Data Analyst', 'Cochin', '2023-05-30'),
(110, 'Meera Iyer', 35, 90000.00, 'Product Manager', 'Ahmedabad', '2018-08-14');

SELECT * FROM EMPLOYEES;

-- COPYPASTE OF THE OUTPUT in CSV Format and terminate with ;
/*'101', 'Amit Sharma', '29', '55000.00', 'Software Engineer', 'Bangalore', '2022-03-15'
'102', 'Priya Verma', '34', '72000.50', 'Project Manager', 'Mumbai ', '2021-07-01'
'103', 'Rahul Mehta', '26', '48000.75', 'QA Analyst', 'Pune ', '2023-01-10'
'104', 'Sneha Reddy', '31', '61000.00', 'Business Analyst', 'Hyderabad ', '2020-11-20'
'105', 'Karan Singh', '38', '85000.00', 'Tech Lead', 'Delhi ', '2019-06-05'
'106', 'Neha Joshi', '27', '53000.25', 'UI/UX Designer', 'Chennai ', '2022-09-12'
'107', 'Vikram Das', '30', '60000.00', 'DevOps Engineer', 'Kolkata', '2021-04-18'
'108', 'Ritu Malhotra', '33', '75000.00', 'HR Manager', 'Jaipur', '2020-02-25'
'109', 'Arjun Nair', '28', '58000.00', 'Data Analyst', 'Cochin', '2023-05-30'
'110', 'Meera Iyer', '35', '90000.00', 'Product Manager', 'Ahmedabad', '2018-08-14'*/


-- perform the following procedures on the employee database and copy paste the output in the space provided
-- A. Insert Procedure
-- 1. Write a stored procedure named InsertEmployee to insert a new employee record into the Employee table with all fields as input parameters.
DELIMITER $$
CREATE PROCEDURE INSEMP(
    IN emp_id INT,
    IN emp_name VARCHAR(50),
    IN age INT,
    IN salary DECIMAL(10,2),
    IN designation VARCHAR(30),
    IN address VARCHAR(100),
    IN join_date DATE)
BEGIN
    INSERT INTO employees (emp_id, emp_name, age, salary, designation, address, join_date)
    VALUES (emp_id, emp_name, age, salary, designation, address, join_date);
END $$
DELIMITER ;

CALL INSEMP(101, 'John Doe', 30, 55000.00, 'Manager', '123 Main Street', '2025-10-13');
SELECT * FROM EMPLOYEES;

-- 2. Modify the insert procedure to ensure the employee’s age must be between 18 and 60.
      -- If not, display a message: "Invalid age, employee not added."
DELIMITER $$
CREATE PROCEDURE INSEMP(
    IN emp_id INT,
    IN emp_name VARCHAR(50),
    IN age INT,
    IN salary DECIMAL(10,2),
    IN designation VARCHAR(30),
    IN address VARCHAR(100),
    IN join_date DATE)
BEGIN
    -- Check if age is between 18 and 60
    IF age < 18 OR age > 60 THEN
        SELECT 'Invalid age, employee not added.' AS Message;
    ELSE
        INSERT INTO EMPLOYEES (emp_id, emp_name, age, salary, designation, address, join_date)
        VALUES (emp_id, emp_name, age, salary, designation, address, join_date);
    END IF;
END $$
DELIMITER ;
CALL INSEMP(101, 'John Doe', 30, 55000.00, 'Manager', '123 Main Street', '2025-10-13');
SELECT * FROM EMPLOYEES;

-- 3. Create a procedure that inserts a new employee record.
          -- If the salary is not provided, assign a default salary of 20000.
DELIMITER $$
CREATE PROCEDURE InsertEmployeeWithDefaultSalary(
    IN emp_id INT,
    IN emp_name VARCHAR(50),
    IN age INT,
    IN salary DECIMAL(10,2),  
    IN designation VARCHAR(30),
    IN address VARCHAR(100),
    IN join_date DATE)
BEGIN
    IF salary IS NULL OR salary = 0 THEN
        SET salary = 20000.00;
    END IF;
    INSERT INTO EMPLOYEES (emp_id, emp_name, age, salary, designation, address, join_date)
    VALUES (emp_id, emp_name, age, salary, designation, address, join_date);
END $$
DELIMITER ;

-- 4. Write a procedure that inserts three new employee records in a single procedure using multiple INSERT statements.
DELIMITER $$
CREATE PROCEDURE Ins3Emp()
BEGIN
    INSERT INTO EMPLOYEES (emp_id, emp_name, age, salary, designation, address, join_date)
    VALUES (111, 'Ankit Sharma', 29, 50000.00, 'Developer', 'Bangalore', '2023-01-15');
    
    INSERT INTO EMPLOYEES (emp_id, emp_name, age, salary, designation, address, join_date)
    VALUES (112, 'Pooja Singh', 32, 65000.00, 'Business Analyst', 'Mumbai', '2022-05-20');
    
    INSERT INTO EMPLOYEES (emp_id, emp_name, age, salary, designation, address, join_date)
    VALUES (113, 'Rahul Kapoor', 28, 48000.00, 'QA Engineer', 'Pune', '2023-03-10');
END $$
DELIMITER ;

SELECT * FROM EMPLOYEES;

-- B.  Update Procedure
/*
Update Salary:
Write a stored procedure named UpdateSalary to update an employee’s salary based on their empid.

Increment Salary by Percentage:
Create a procedure to increase the salary by 10% for all employees whose designation = 'Manager'.

Update Designation:
Write a procedure to update the designation of an employee by empid.
Example: Promote an employee from 'Clerk' to 'Senior Clerk'.

Update Address:
Write a procedure to update the address of an employee when empid is given as input.

Conditional Update (Age Check):
Create a procedure that updates salary only if the employee’s age > 40; otherwise, print "Not eligible for salary update."

*/
DELIMITER $$
CREATE PROCEDURE UpdateSalary(
    IN emp_id INT,
    IN new_salary DECIMAL(10,2))
BEGIN
    UPDATE EMPLOYEES
    SET salary = new_salary
    WHERE emp_id = emp_id;
END $$
DELIMITER ;
CALL UpdateSalary(101, 60000.00);
SELECT * FROM EMPLOYEES WHERE emp_id = 101;


DELIMITER $$
CREATE PROCEDURE IncrementManagerSalary()
BEGIN
    UPDATE EMPLOYEES
    SET salary = salary * 1.10
    WHERE designation = 'Manager';
END $$
DELIMITER ;
SELECT * FROM EMPLOYEES WHERE designation = 'Manager';


DELIMITER $$
CREATE PROCEDURE UpdateDesignation(
    IN emp_id INT,
    IN new_designation VARCHAR(30))
BEGIN
    UPDATE EMPLOYEES
    SET designation = new_designation
    WHERE emp_id = emp_id;
END $$
DELIMITER ;
CALL UpdateDesignation(102, 'Senior Clerk');
SELECT emp_id, emp_name, designation FROM EMPLOYEES WHERE emp_id = 102;

DELIMITER $$
CREATE PROCEDURE UpdateAddress(
    IN emp_id INT,
    IN new_address VARCHAR(100))
BEGIN
    UPDATE EMPLOYEES
    SET address = new_address
    WHERE emp_id = emp_id;
END $$
DELIMITER ;
CALL UpdateAddress(103, 'Bangalore');
SELECT emp_id, emp_name, address FROM EMPLOYEES WHERE emp_id = 103;


DELIMITER $$
CREATE PROCEDURE ConditionalSalaryUpdate(
    IN emp_id INT,
    IN increment DECIMAL(10,2))
BEGIN
    DECLARE emp_age INT;
    SELECT age INTO emp_age
    FROM EMPLOYEES
    WHERE emp_id = emp_id;
    IF emp_age > 40 THEN
        UPDATE EMPLOYEES
        SET salary = salary + increment
        WHERE emp_id = emp_id;
    ELSE
        SELECT 'Not eligible for salary update.' AS Message;
    END IF;
END $$
DELIMITER ;
CALL ConditionalSalaryUpdate(105, 5000.00);
SELECT emp_id, emp_name, designation FROM EMPLOYEES WHERE emp_id = 105;


-- C. Delete Procedure
/*
Delete by empid:
Write a stored procedure named DeleteEmployee to delete an employee record using their empid.

Delete by Designation:
Create a procedure that deletes all employees belonging to a specific designation (e.g., 'Intern').

Delete Based on Salary Range:
Write a procedure to delete employees whose salary is less than ₹15000.

Delete by Joining Year:
Write a procedure to delete employees who joined before the year 2015.
*/

DELIMITER $$
CREATE PROCEDURE DLTEmp(IN p_emp_id INT)
BEGIN
    DELETE FROM EMPLOYEES
    WHERE emp_id = p_emp_id;
END $$
DELIMITER ;
CALL DLTEmp(101);


DELIMITER $$
CREATE PROCEDURE DLTEmp(IN p_desig VARCHAR(30))
BEGIN
    DELETE FROM EMPLOYEES
    WHERE designation = p_desig;
END $$
DELIMITER ;
CALL DLTEmp('Intern');


DELIMITER $$

CREATE PROCEDURE DeleteBySalaryRange()
BEGIN
    DELETE FROM EMPLOYEES
    WHERE salary < 15000;
END $$

DELIMITER ;

CALL DeleteBySalaryRange();



DELIMITER $$

CREATE PROCEDURE DeleteByJoiningYear()
BEGIN
    DELETE FROM EMPLOYEES
    WHERE YEAR(join_date) < 2015;
END $$

DELIMITER ;

CALL DeleteByJoiningYear();


-- End of Lab Experiment 
-- Upload the Completed worksheet in the google classroom with file name USN _ LabExperiment01
