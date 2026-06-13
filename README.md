# Day 13 - Advanced SQL Operations Using Python and MySQL

## Overview

This project demonstrates the implementation of advanced SQL concepts using MySQL and Python. The objective is to perform data analysis and retrieval operations on student and course information through SQL queries executed from a Python application.

## Features Implemented

* GROUP BY Clause
* GROUP BY with Multiple Columns
* HAVING Clause with COUNT()
* HAVING Clause with AVG()
* HAVING Clause with SUM()
* INNER JOIN
* LEFT JOIN
* RIGHT JOIN
* FULL JOIN (implemented using UNION)

## Database Structure

### Students Table

Stores student details including:

* Student ID
* Student Name
* Department
* Academic Year
* Marks

### Courses Table

Stores course information including:

* Course ID
* Student ID
* Course Name

## Technologies Used

* Python 3
* MySQL Database
* MySQL Connector for Python
* Visual Studio Code
* MySQL Workbench

## Project Files

### `sqldatabase.sql`

Contains:

* Database creation
* Table creation
* Sample data insertion
* SQL queries for Group By, Having, and Join operations

### `day13_assignment.py`

Python program that:

* Connects to MySQL Database
* Executes SQL queries
* Retrieves and displays results
* Demonstrates advanced SQL operations through Python

## Sample Operations Performed

### Aggregation Operations

* Department-wise student count
* Department and year-wise grouping
* Average marks by department
* Total marks by department

### Join Operations

* INNER JOIN
* LEFT JOIN
* RIGHT JOIN
* FULL JOIN using UNION

## How to Run

### Step 1: Execute SQL Script

Run the `sqldatabase.sql` file in MySQL Workbench to create the database and tables.

### Step 2: Install MySQL Connector

```bash
pip install mysql-connector-python
```

### Step 3: Configure Database Connection

Update the database credentials in `day13_assignment.py` if required.

### Step 4: Run the Python Program

```bash
python day13_assignment.py
```

## Learning Outcomes

This project provides hands-on experience with:

* SQL Aggregation Functions
* GROUP BY and HAVING Clauses
* Relational Database Joins
* Database Connectivity using Python
* Executing SQL Queries through Python Programs




