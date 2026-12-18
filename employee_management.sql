-- Create the Departments table.
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL UNIQUE,
    Location VARCHAR(50)
);


-- Create the Employees table.
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    JobTitle VARCHAR(50),
    Salary DECIMAL(10,2) CHECK (Salary >= 0),
    JoiningDate DATE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);


-- Create the Attendance table.
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    EmployeeID INT NOT NULL,
    AttendanceDate DATE NOT NULL,
    Status VARCHAR(10) NOT NULL
        CHECK (Status IN ('Present', 'Absent')),
    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID)
);


-- Insert values into Departments
INSERT INTO Departments (DepartmentID, DepartmentName, Location)
VALUES
(1, 'HR', 'Chennai'),
(2, 'IT', 'Coimbatore'),
(3, 'Finance', 'Chennai'),
(4, 'Sales', 'Bengaluru');


-- Insert values into Employees
INSERT INTO Employees
(EmployeeID, FirstName, LastName, Email, Phone, JobTitle,
 Salary, JoiningDate, DepartmentID)
VALUES
(101, 'Arun', 'Kumar', 'arun@example.com', '9876500001',
 'HR Executive', 30000.00, '2024-01-15', 1),
(102, 'Priya', 'Ravi', 'priya@example.com', '9876500002',
 'Software Developer', 55000.00, '2023-06-10', 2),
(103, 'Karthik', 'Raj', 'karthik@example.com', '9876500003',
 'Accountant', 42000.00, '2022-11-01', 3),
(104, 'Divya', 'S', 'divya@example.com', '9876500004',
 'Sales Executive', 32000.00, '2024-03-20', 4),
(105, 'Manoj', 'K', 'manoj@example.com', '9876500005',
 'Data Analyst', 50000.00, '2023-08-05', 2),
(106, 'Meena', 'Devi', 'meena@example.com', '9876500006',
 'HR Manager', 60000.00, '2021-04-12', 1);


-- Insert values into Attendance
INSERT INTO Attendance
(AttendanceID, EmployeeID, AttendanceDate, Status)
VALUES
(1, 101, '2026-12-08', 'Present'),
(2, 102, '2026-12-08', 'Present'),
(3, 103, '2026-12-08', 'Absent'),
(4, 104, '2026-12-08', 'Present'),
(5, 105, '2026-12-08', 'Absent'),
(6, 106, '2026-12-08', 'Present'),
(7, 101, '2026-12-09', 'Present'),
(8, 102, '2026-12-09', 'Absent'),
(9, 103, '2026-12-09', 'Present'),
(10, 104, '2026-12-09', 'Present'),
(11, 105, '2026-12-09', 'Present'),
(12, 106, '2026-12-09', 'Present');


-- Check inserted records
-- Check Departments records
SELECT * FROM Departments;


-- Check Employees records
SELECT * FROM Employees;

-- Check Attendance records
SELECT * FROM Attendance;



-- Query 1: How many employees are working in each department?
-- Business purpose: Helps management understand department-wise employee strength. This supports Solution 4.
SELECT
    d.DepartmentName,
    COUNT(e.EmployeeID) AS EmployeeCount
FROM Departments d
LEFT JOIN Employees e
    ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY EmployeeCount DESC;
-- Expected interpretation: The result displays each department and its employee count. LEFT JOIN also includes departments that currently have no employees.



-- Query 2: What is the total salary allocated to each department?
-- Business purpose: Helps management review salary distribution by department. This supports Solution 5.
SELECT
    d.DepartmentName,
    SUM(e.Salary) AS TotalDepartmentSalary
FROM Departments d
INNER JOIN Employees e
    ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY TotalDepartmentSalary DESC;
-- Expected interpretation: The result shows the combined salary amount for employees in each department.


-- Business purpose: Identifies the employee receiving the highest salary. This supports Solution 6.
SELECT
    EmployeeID,
    CONCAT(FirstName, ' ', LastName) AS EmployeeName,
    JobTitle,
    Salary
FROM Employees
ORDER BY Salary DESC
LIMIT 1;
-- Expected interpretation: The first row after sorting by salary in descending order is the highest-paid employee. If multiple employees share the highest salary, use a ranking query to show all ties.


-- Query 4: How many present and absent records does each employee have?
-- Business purpose: Summarizes each employee's recorded attendance. This supports Solution 7.
SELECT
    e.EmployeeID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    SUM(CASE WHEN a.Status = 'Present' THEN 1 ELSE 0 END) AS PresentDays,
    SUM(CASE WHEN a.Status = 'Absent' THEN 1 ELSE 0 END) AS AbsentDays
FROM Employees e
LEFT JOIN Attendance a
    ON e.EmployeeID = a.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY e.EmployeeID;
-- Expected interpretation: The result provides present and absent record totals for every employee. It counts attendance entries, not necessarily working days in a month.



-- Query 5: Which employees were absent on a selected date?
-- Business purpose: Helps HR quickly identify employees marked absent on a particular date. This supports Solution 7.
SELECT
    e.EmployeeID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    d.DepartmentName,
    a.AttendanceDate,
    a.Status
FROM Attendance a
INNER JOIN Employees e
    ON a.EmployeeID = e.EmployeeID
INNER JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
WHERE a.AttendanceDate = '2026-12-08'
  AND a.Status = 'Absent'
ORDER BY e.EmployeeID;