
-- PROJECT: EMPLOYEE MANAGEMENT SYSTEM
-- DATABASE: MySQL

-- 1. Create Database
CREATE DATABASE EmployeeManagement;

USE EmployeeManagement;

-- 2. Create Department Table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

-- 3. Create Employee Table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2),
    department_id INT,
    joining_date DATE,
    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
);

-- 4. Insert Department Records
INSERT INTO Departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');

-- 5. Insert Employee Records
INSERT INTO Employees VALUES
(101, 'Rahul Sharma', 'rahul@gmail.com', 45000, 1, '2024-01-15'),
(102, 'Priya Verma', 'priya@gmail.com', 55000, 2, '2023-05-20'),
(103, 'Amit Kumar', 'amit@gmail.com', 60000, 1, '2022-08-10'),
(104, 'Sneha Singh', 'sneha@gmail.com', 40000, 3, '2024-03-12'),
(105, 'Rohan Gupta', 'rohan@gmail.com', 50000, 4, '2023-11-01'),
(106, 'Neha Patel', 'neha@gmail.com', 65000, 3, '2022-06-18'),
(107, 'Karan Mehta', 'karan@gmail.com', 35000, 2, '2024-07-25');

-- 6. Display All Employees
SELECT * FROM Employees;

-- 7. Display Employees Earning More Than 45000
SELECT * FROM Employees
WHERE salary > 45000;

-- 8. Sort Employees by Salary (Highest First)
SELECT * FROM Employees
ORDER BY salary DESC;

-- 9. Find Total Number of Employees
SELECT COUNT(*) AS total_employees
FROM Employees;

-- 10. Find Average Salary
SELECT AVG(salary) AS average_salary
FROM Employees;

-- 11. Find Highest and Lowest Salary
SELECT MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM Employees;

-- 12. Department-wise Employee Count
SELECT department_id, COUNT(*) AS employee_count
FROM Employees
GROUP BY department_id;

-- 13. Departments Having More Than One Employee
SELECT department_id, COUNT(*) AS employee_count
FROM Employees
GROUP BY department_id
HAVING COUNT(*) > 1;

-- 14. Display Employee Names with Department Names
SELECT Employees.employee_name,
       Departments.department_name
FROM Employees
INNER JOIN Departments
ON Employees.department_id = Departments.department_id;

-- 15. Update Employee Salary
UPDATE Employees
SET salary = 48000
WHERE employee_id = 101;

-- 16. Search Employee by Name
SELECT * FROM Employees
WHERE employee_name LIKE 'P%';

-- 17. Find Employees Within a Salary Range
SELECT * FROM Employees
WHERE salary BETWEEN 40000 AND 60000;

-- 18. Delete an Employee (Example)
-- Uncomment the following query to execute it:
-- DELETE FROM Employees WHERE employee_id = 107;

-- 19. Display Final Employee Records
SELECT * FROM Employees;
