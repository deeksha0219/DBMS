CREATE DATABASE EMPLOYEEMANAGEMENT;
USE EMPLOYEEMANAGEMENT;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    location VARCHAR(50)
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    age INT,
    salary DECIMAL(12,2),
    designation VARCHAR(50),
    address VARCHAR(200),
    doj DATE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
        
);
DESC Employee ;
DESC Department ;

-- 2. INSERT DATA (4 departments, 6 employees)
INSERT INTO Department (dept_id, dept_name, location) VALUES
(10, 'HR', 'Mumbai'),
(20, 'Finance', 'Bengaluru'),
(30, 'Sales', 'Delhi'),
(40, 'Development', 'Hyderabad');

INSERT INTO Employee (emp_id, emp_name, age, salary, designation, address, doj, dept_id) VALUES
(1001, 'Ananya Rao', 28, 45000.00, 'HR Executive', 'Andheri, Mumbai', '2021-04-12', 10),
(1002, 'Rohit Sharma', 32, 72000.00, 'Developer', 'HSR Layout, Bengaluru', '2019-08-01', 40),
(1003, 'Suhani Mehta', 26, 38000.00, 'Sales Executive', 'Karol Bagh, Delhi', '2022-01-20', 30),
(1004, 'Vikram Patel', 45, 98000.00, 'Finance Manager', 'Koramangala, Bengaluru', '2015-06-15', 20),
(1005, 'Deepa Iyer', 30, 52000.00, 'Developer', 'Banjara Hills, Hyderabad', '2020-11-03', 40),
(1006, 'Arjun Verma', 24, 30000.00, 'Intern', 'Powai, Mumbai', '2024-07-10', NULL);  -- no department assigned

-- 3. UPDATE QUERY
-- Q3: ₹5,000 salary increment for all employees working as 'Developer'
UPDATE Employee SET salary = salary + 5000 WHERE designation = 'Developer';
SELECT * FROM Employee WHERE designation='Developer';

-- (You can run SELECT * FROM Employee WHERE designation='Developer' to verify.)

-- 4. SELECT with AGGREGATE FUNCTIONS
-- Q4: total employees, avg salary, highest salary, lowest salary for each department
SELECT d.dept_id, d.dept_name,
    COUNT(e.emp_id) AS total_employees,
    ROUND(AVG(e.salary), 2) AS average_salary,
    MAX(e.salary) AS highest_salary,
    MIN(e.salary) AS lowest_salary
FROM Department d LEFT JOIN Employee e ON d.dept_id = e.dept_id GROUP BY d.dept_id, d.dept_name;

-- 5. SELECT with STRING FUNCTIONS
-- Q5: employee’s name and designation in uppercase and a combined sentence
SELECT UPPER(emp_name) AS employee_name_upper, UPPER(designation) AS designation_upper, CONCAT(emp_name, ' works as ', designation) AS role_sentence
FROM Employee;

-- 6. SELECT with DATE FUNCTIONS
-- Q6: display joining year and number of years worked till date
SELECT emp_id, emp_name, doj, YEAR(doj) AS joining_year, TIMESTAMPDIFF(YEAR, doj, CURDATE()) AS years_worked
FROM Employee;

-- 7. SELECT using OPERATORS
-- Q7: names and salaries of employees with salary between 40,000 and 80,000, excluding Sales
SELECT emp_name, salary, designation FROM Employee e LEFT JOIN Department d ON e.dept_id = d.dept_id WHERE e.salary BETWEEN 40000 AND 80000 AND (d.dept_name IS NULL OR d.dept_name <> 'Sales');

-- 8. INNER JOIN QUERY
-- Q8: employee’s name, designation, department name, and location
SELECT e.emp_name, e.designation, d.dept_name, d.location FROM Employee e INNER JOIN Department d ON e.dept_id = d.dept_id;

-- 9. LEFT OUTER JOIN QUERY
-- Q9: all employees and their department names (include employees with no dept)
SELECT e.emp_name, e.designation, d.dept_name FROM Employee e LEFT JOIN Department d ON e.dept_id = d.dept_id;

-- 10. RIGHT OUTER JOIN QUERY
-- Q10: all departments and employees working in them (include empty departments)
SELECT
    d.dept_id,
    d.dept_name,
    e.emp_id,
    e.emp_name,
    e.designation FROM Employee e RIGHT JOIN Department d ON e.dept_id = d.dept_id ORDER BY d.dept_id, e.emp_id;

-- 11. STORED PROCEDURE – INSERT
-- Q11: Create InsertEmployee procedure and execute it
DELIMITER $$
DROP PROCEDURE IF EXISTS InsertEmployee $$
CREATE PROCEDURE InsertEmployee(
    IN p_emp_id INT,
    IN p_emp_name VARCHAR(100),
    IN p_age INT,
    IN p_salary DECIMAL(12,2),
    IN p_designation VARCHAR(50),
    IN p_address VARCHAR(200),
    IN p_doj DATE,
    IN p_dept_id INT
)
BEGIN
    INSERT INTO Employee (emp_id, emp_name, age, salary, designation, address, doj, dept_id)
    VALUES (p_emp_id, p_emp_name, p_age, p_salary, p_designation, p_address, p_doj, p_dept_id);
END $$
DELIMITER ;

-- Example call to insert a new employee
CALL InSEmp(1007, 'Meera Joshi', 29, 47000.00, 'HR Executive', 'Juhu, Mumbai', '2023-05-02', 10);

-- 12. STORED PROCEDURE – UPDATE
-- Q12: Create UpdateSalary procedure and call it
DELIMITER $$
DROP PROCEDURE IF EXISTS UpdateSalary $$
CREATE PROCEDURE UpdateSalary(
    IN p_emp_id INT,
    IN p_new_salary DECIMAL(12,2)
)
BEGIN
    UPDATE Employee
    SET salary = p_new_salary
    WHERE emp_id = p_emp_id;
END $$
DELIMITER ;

-- Example call: update salary of emp_id 1001 to 48000
CALL UpdateSalary(1001, 48000.00);

-- 13. STORED PROCEDURE – DELETE
-- Q13: Create DeleteEmployee procedure and call it
DELIMITER $$
DROP PROCEDURE IF EXISTS DeleteEmployee $$
CREATE PROCEDURE DeleteEmployee(
    IN p_emp_id INT
)
BEGIN
    DELETE FROM Employee
    WHERE emp_id = p_emp_id;
END $$
DELIMITER ;

-- Example call: remove employee with emp_id 1006
CALL DeleteEmployee(1006);

-- 14. COMPREHENSIVE QUERY
-- Q14: Employee Name, Department Name, Years Worked, Salary after increment
-- Include only employees who worked more than 2 years.
-- "Salary after increment" adds ₹5,000 if designation = 'Developer' (same increment policy)
SELECT
    e.emp_name AS employee_name,
    d.dept_name AS department_name,
    TIMESTAMPDIFF(YEAR, e.doj, CURDATE()) AS years_worked,
    (e.salary + CASE WHEN e.designation = 'Developer' THEN 5000 ELSE 0 END) AS salary_after_increment
FROM Employee e
LEFT JOIN Department d ON e.dept_id = d.dept_id
WHERE TIMESTAMPDIFF(YEAR, e.doj, CURDATE()) > 2
ORDER BY years_worked DESC, e.emp_name;
