Project Title:
-
- Salon Management Database System

Project Description:
-
- A MariaDB database for a beauty salon. It stores departments, job roles, employees, clients, services, appointments, invoices, and client reviews. It supports day-to-day salon work such as booking appointments, billing clients, and collecting feedback, and it uses role-based user accounts so each staff member can only see and change the data their job needs.

Objectives:
-
- Organize salon records (staff, clients, services) in one consistent database
- Track appointments between clients, employees, and services
- Record one invoice and one review per appointment
- Keep data valid using primary keys, foreign keys, NOT NULL, and UNIQUE constraints
- Protect sensitive data by limiting each staff role to the tables and columns it needs
- Answer business questions (revenue, bookings, ratings) with SQL queries

Database Features:
-
- Readable auto-generated IDs using sequences (e.g. DEP-200000, EMP-100000, CLI-400000, APT-600000)
UUID columns on clients, services, appointments, reviews, and invoices
- Foreign keys that block appointments, reviews, or invoices pointing to records that do not exist
- UNIQUE rules: no duplicate phone numbers or emails, one review and one invoice per appointment
- Default values for client registration date, review date, and invoice date
- Five user accounts with role-based privileges:
    - manager: full access to the salon database
    - receptionist: manages clients, appointments, invoices, and reviews; sees only basic employee info
    - accountant: manages invoices; reads appointments, services, employees, jobs, and client names
    - hairstylist / nailtechnician: read-only access to appointments, services, and client names and notes
- Column-level privileges so staff only see the client and employee fields they need

Database Entities:
-
- departments: salon departments (department_id, department_name)
- jobs: job titles and salary ranges (job_id, job_title, min_salary, max_salary)
- employees: staff details, job, department, salary, and status
- clients: client contact details, birthdate, notes, and registration date
- services: salon services with category, duration, and base price
- appointments: links a client, employee, and service to a date, time, and status
- reviews: client rating and comment for an appointment
- invoices: amount, payment method, and payment status for an appointment

Technologies Used:
-
- MariaDB (version 10.7 or newer)
- SQL
- DBeaver

SQL Operations Implemented:
-
- DDL: DROP DATABASE, CREATE DATABASE, CREATE SEQUENCE, CREATE TABLE
- Constraints: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, DEFAULT
- DML: INSERT INTO ... VALUES (with subqueries to look up foreign keys)
- SELECT with WHERE, ORDER BY, LIKE, BETWEEN, IN, IS NULL, DISTINCT, LIMIT
- JOINs across multiple tables
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX with GROUP BY and HAVING
- Subqueries: single-row, IN, EXISTS / NOT EXISTS
- Set operators: UNION, UNION ALL, INTERSECT, EXCEPT
- User management: CREATE USER, GRANT (table-level and column-level)

How to Run:
-
- Requirements: MariaDB 10.7 or newer, and a root (admin) account
- Run the files in this order:
    - create-queries.sql: builds the salon database, sequences, tables, user accounts, and privileges
    - role-privileges.sql: optional; the same accounts and grants are already in create-queries.sql (safe to re-run if the accounts are missing)
    - insert-queries.sql: adds the sample data (must run after the tables exist)
    - select-queries.sql: sample queries to view and test the data
- In DBeaver: open each file, make sure the connection uses the salon database, and press Alt+X (Execute SQL Script) to run the whole file
- From the command line:
    - mariadb -u root -p < create-queries.sql
    - mariadb -u root -p salon < insert-queries.sql
    - mariadb -u root -p salon < select-queries.sql
- Note: create-queries.sql drops and recreates the salon database, so re-running it deletes all existing data