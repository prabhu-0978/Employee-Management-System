# Employee Management System using PostgreSQL

## 📌 Project Overview

The Employee Management System is a beginner-level SQL project developed using PostgreSQL.

The main objective of this project is to manage employee details, department information, salary details, and attendance records using a relational database.

## 🛠️ Tools & Technologies

- PostgreSQL
- pgAdmin 4
- SQL

## 🗂️ Database Structure

This project contains three tables:

### 1. Departments
Stores department information.

- DepartmentID
- DepartmentName
- Location

### 2. Employees
Stores employee information.

- EmployeeID
- FirstName
- LastName
- Email
- Phone
- JobTitle
- Salary
- JoiningDate
- DepartmentID

### 3. Attendance
Stores employee attendance records.

- AttendanceID
- EmployeeID
- AttendanceDate
- Status

## 📚 SQL Concepts Used

- CREATE TABLE
- INSERT INTO
- SELECT
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE Constraint
- CHECK Constraint
- NOT NULL Constraint
- COUNT() and SUM()
- GROUP BY
- ORDER BY
- INNER JOIN
- LEFT JOIN
- CASE WHEN
- CONCAT()

## 📊 Business Analysis Queries

This project answers the following business questions:

1. How many employees are working in each department?
2. What is the total salary allocated to each department?
3. Who is the highest-paid employee?
4. How many present and absent records does each employee have?
5. Which employees were absent on a selected date?

## 💡 Key Learning

Through this project, I gained practical experience in:

- Creating relational databases and tables.
- Managing employee data using SQL.
- Understanding primary and foreign keys.
- Performing data analysis using aggregate functions.
- Retrieving meaningful insights using SQL joins.
- Solving basic business problems using SQL queries.

## 👨‍💻 Author

Prabhu R - Aspiring Data Analyst

## ⭐ Project Status

Completed
