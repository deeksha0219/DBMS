-- Lab Experiment 05: To implement different types of joins: Inner Join, Outer Join (Left, Right, Full), and Natural Join.

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: DEEKSHA
-- USN: 1RUA24BCA0020
-- SECTION: A
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

/*'root@localhost', 'RVU-PV-015', '8.4.6', '2025-09-22 05:54:31'*/


-- Write your code below this line along with the output 
CREATE DATABASE E_COMMERCE;
USE E_COMMERCE;

-- table 01: Customers
-- CREATE  a TABLE named Customers (customer_id INT PRIMARY KEY,customer_name VARCHAR(50),city VARCHAR(50)
CREATE TABLE CUSTOMERS
(customer_id INT PRIMARY KEY,
customer_name VARCHAR(50),
city VARCHAR(50));
DESC CUSTOMERS;
 
-- insert 5 records
INSERT INTO CUSTOMERS (customer_id ,customer_name ,city) VALUE
('111', 'VIRAT','BENGALURU'), 
('112', 'MAXWELL','MYSURU'), 
('113', 'PADDIKAL','MANGALURU'), 
('114', 'KISHAN','COORG'), 
('115', 'PLESSIS','KGF');
SELECT * FROM CUSTOMERS;

-- TABLE:02 Orders Table

-- CREATE a TABLE named Orders (order_id INT PRIMARY KEY,customer_id INT foreign key,product_name VARCHAR(50),order_date DATE,
    -- insert 5 records
CREATE TABLE ORDERS
 (order_id INT PRIMARY KEY,
 customer_id INT,
 FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMERS (CUSTOMER_ID),
 product_name VARCHAR(50),
 order_date DATE);
DESC ORDERS;

INSERT INTO ORDERS(order_id ,customer_id ,product_name ,order_date) VALUE
(101, 111, ' Mouse', '2025-09-22'),
(102, 112, ' Keyboard', '2025-09-21'),
(103, 113, ' Monitor', '2025-09-20'),
(104, 114, 'phone', '2025-09-19'),
(105, 115, 'Laptop', '2025-09-18');

SELECT * FROM ORDERS;

-- TASK FOR STUDENTS 

 
-- Write and Execute Queries
/*
1. Inner Join – 
   Find all orders placed by customers from the city "Bangalore."
   List all customers with the products they ordered.
   Show customer names and their order dates.
   Display order IDs with the corresponding customer names.
   Find the number of orders placed by each customer.
   Show city names along with the products ordered by customers.
*/
SELECT c.city , o.product_name
FROM Customers c
INNER JOIN Orders o ON c.Customer_ID = o.Customer_ID
WHERE c.City = 'BENGALURU';

/*'BENGALURU', ' Mouse'*/

SELECT Customer_name,product_name
FROM Customers,Orders
WHERE Customers.customer_id = Orders.customer_id;
/*'VIRAT', ' Mouse'
'MAXWELL', ' Keyboard'
'PADDIKAL', ' Monitor'
'KISHAN', 'phone'
'PLESSIS', 'Laptop'*/

SELECT Customer_name,Order_date
FROM Customers,Orders
WHERE Customers.customer_id = Orders.customer_id;
/*'VIRAT', '2025-09-22'
'MAXWELL', '2025-09-21'
'PADDIKAL', '2025-09-20'
'KISHAN', '2025-09-19'
'PLESSIS', '2025-09-18'*/

SELECT Order_id,Customer_name
FROM Orders,Customers
WHERE Customers.customer_id = Orders.customer_id;
/*'101', 'VIRAT'
'102', 'MAXWELL'
'103', 'PADDIKAL'
'104', 'KISHAN'
'105', 'PLESSIS'
*/

SELECT Customer_name, COUNT(order_id) AS OrderCount
FROM Customers, Orders
WHERE Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.Customer_name;
/*'VIRAT', '1'
'MAXWELL', '1'
'PADDIKAL', '1'
'KISHAN', '1'
'PLESSIS', '1'*/

SELECT City,product_name
FROM Customers,Orders
WHERE Customers.customer_id = Orders.customer_id;
/*'BENGALURU', ' Mouse'
'MYSURU', ' Keyboard'
'MANGALURU', ' Monitor'
'COORG', 'phone'
'KGF', 'Laptop'*/


/*
2  Left Outer Join – 
    Find all customers and their orders, even if a customer has no orders.
    List all customers and the products they ordered.
    Show customer IDs, names, and their order IDs.
    Find the total number of orders (if any) placed by each customer.
    Retrieve customers who have not placed any orders.
	Display customer names with their order dates.
-- Write your code below this line along with the output 
*/
SELECT Customer_name,order_id,product_name
FROM Customers LEFT OUTER JOIN Orders
ON Customers.Customer_id = Orders.Customer_id;
/*'VIRAT', '101', ' Mouse'
'MAXWELL', '102', ' Keyboard'
'PADDIKAL', '103', ' Monitor'
'KISHAN', '104', 'phone'
'PLESSIS', '105', 'Laptop'*/

SELECT Customer_name,product_name
FROM Customers LEFT OUTER JOIN Orders
ON Customers.Customer_id = Orders.Customer_id;
/*'VIRAT', ' Mouse'
'MAXWELL', ' Keyboard'
'PADDIKAL', ' Monitor'
'KISHAN', 'phone'
'PLESSIS', 'Laptop'*/

SELECT Customers.Customer_id,Customer_name,order_id
FROM Customers LEFT OUTER JOIN Orders
ON Customers.Customer_id = Orders.Customer_id;
/*'111', 'VIRAT', '101'
'112', 'MAXWELL', '102'
'113', 'PADDIKAL', '103'
'114', 'KISHAN', '104'
'115', 'PLESSIS', '105'*/

SELECT Customer_name, COUNT(order_id) AS OrderCount
FROM Customers LEFT OUTER JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.Customer_name;
/*'VIRAT', '1'
'MAXWELL', '1'
'PADDIKAL', '1'
'KISHAN', '1'
'PLESSIS', '1'*/

SELECT Customer_name
FROM Customers LEFT OUTER JOIN Orders
ON Customers.Customer_id = Orders.Customer_id
WHERE order_id IS NULL;

/*Customer_name*/

SELECT Customer_name,order_date
 FROM Customers LEFT OUTER JOIN Orders
 ON Customers.customer_id = Orders.customer_id;
/*'VIRAT', '2025-09-22'
'MAXWELL', '2025-09-21'
'PADDIKAL', '2025-09-20'
'KISHAN', '2025-09-19'
'PLESSIS', '2025-09-18'*/



/* 3: Right Outer Join – 
      Find all orders and their corresponding customers, even if an order doesn't have a customer associated with it.
      Show all orders with the customer names.
      Display product names with the customers who ordered them.
	  List order IDs with customer cities.
      Find the number of orders per customer (include those without orders).
	  Retrieve customers who do not have any matching orders.
     Write your code below this line along with the output 
 */
SELECT product_name,Customer_name
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id;
/*' Mouse', 'VIRAT'
' Keyboard', 'MAXWELL'
' Monitor', 'PADDIKAL'
'phone', 'KISHAN'
'Laptop', 'PLESSIS'*/

SELECT order_id,product_name,Customer_name
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id;
/*'101', ' Mouse', 'VIRAT'
'102', ' Keyboard', 'MAXWELL'
'103', ' Monitor', 'PADDIKAL'
'104', 'phone', 'KISHAN'
'105', 'Laptop', 'PLESSIS'*/

SELECT Customers.customer_id,Customer_name,product_name
FROM Customers RIGHT OUTER JOIN Orders
ON Customers.customer_id = Orders.customer_id;
/*'111', 'VIRAT', ' Mouse'
'112', 'MAXWELL', ' Keyboard'
'113', 'PADDIKAL', ' Monitor'
'114', 'KISHAN', 'phone'
'115', 'PLESSIS', 'Laptop'*/


SELECT order_id,City
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id;
/*'101', 'BENGALURU'
'102', 'MYSURU'
'103', 'MANGALURU'
'104', 'COORG'
'105', 'KGF'*/

SELECT Customer_name, COUNT(order_id) AS OrderCount
FROM Customers RIGHT OUTER JOIN Orders
ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.Customer_name;
/*'VIRAT', '1'
'MAXWELL', '1'
'PADDIKAL', '1'
'KISHAN', '1'
'PLESSIS', '1'*/

SELECT Customer_name
FROM Customers RIGHT OUTER JOIN Orders
ON Customers.Customer_id = Orders.Customer_id
WHERE order_id IS NULL;
/*Customer_name*/

/* 4: Full Outer Join – 
        Find all customers and their orders, including those customers with no orders and orders without a customer.
        List all customers and products, whether they placed an order or not.
        Show customer IDs with order IDs (include unmatched ones).
		Display customer names with order dates.
		Find all unmatched records (customers without orders and orders without customers).
        Show customer cities with products.
     Write your code below this line along with the output 
  */   
SELECT order_id,product_name,Customer_name
FROM Orders LEFT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id
UNION SELECT order_id,product_name,Customer_name
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id;

/*'101', ' Mouse', 'VIRAT'
'102', ' Keyboard', 'MAXWELL'
'103', ' Monitor', 'PADDIKAL'
'104', 'phone', 'KISHAN'
'105', 'Laptop', 'PLESSIS'*/
 
SELECT product_name,Customer_name
FROM Orders LEFT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id
UNION
SELECT product_name,Customer_name
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id;
/*' Mouse', 'VIRAT'
' Keyboard', 'MAXWELL'
' Monitor', 'PADDIKAL'
'phone', 'KISHAN'
'Laptop', 'PLESSIS'*/

SELECT Customers.customer_id,order_id
FROM Orders LEFT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id
UNION
SELECT Customers.customer_id,order_id
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id; 

/*'111', '101'
'112', '102'
'113', '103'
'114', '104'
'115', '105'*/

SELECT Customer_name,order_date
FROM Orders LEFT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id
UNION
SELECT Customer_name,order_date
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id; 
/*'VIRAT', '2025-09-22'
'MAXWELL', '2025-09-21'
'PADDIKAL', '2025-09-20'
'KISHAN', '2025-09-19'
'PLESSIS', '2025-09-18'*/


SELECT Customer_name,order_date
FROM Orders LEFT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id
WHERE order_id IS NULL
UNION
SELECT Customer_name,order_date
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id
WHERE Customers.Customer_id IS NULL;
/*Customer_name, order_date*/

SELECT product_name,City
FROM Orders LEFT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id
UNION
SELECT product_name,City
FROM Orders RIGHT OUTER JOIN Customers
ON Customers.customer_id = Orders.customer_id;
/*' Mouse', 'BENGALURU'
' Keyboard', 'MYSURU'
' Monitor', 'MANGALURU'
'phone', 'COORG'
'Laptop', 'KGF'*/



  /* 5: Natural Join – 
          Find all orders placed by customers.
          List all customers with the products they ordered using NATURAL JOIN.
          Show customer names along with their order dates using NATURAL JOIN.
          Find all customer cities and the products ordered by those customers using NATURAL JOIN.

     Write your code below this line along with the output */

SELECT order_id, product_name, customer_name
FROM Orders NATURAL JOIN Customers;

/*'101', ' Mouse', 'VIRAT'
'102', ' Keyboard', 'MAXWELL'
'103', ' Monitor', 'PADDIKAL'
'104', 'phone', 'KISHAN'
'105', 'Laptop', 'PLESSIS'*/

SELECT product_name, customer_name
FROM Orders NATURAL JOIN Customers;
/*' Mouse', 'VIRAT'
' Keyboard', 'MAXWELL'
' Monitor', 'PADDIKAL'
'phone', 'KISHAN'
'Laptop', 'PLESSIS'*/

SELECT customer_name,order_date
FROM Orders NATURAL JOIN Customers;

/*'VIRAT', '2025-09-22'
'MAXWELL', '2025-09-21'
'PADDIKAL', '2025-09-20'
'KISHAN', '2025-09-19'
'PLESSIS', '2025-09-18'*/

SELECT City,product_name
FROM Orders NATURAL JOIN Customers;
/*'BENGALURU', ' Mouse'
'MYSURU', ' Keyboard'
'MANGALURU', ' Monitor'
'COORG', 'phone'
'KGF', 'Laptop'*/



