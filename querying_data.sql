-- Select all data from a table
/*
Syntax:
SELECT * FROM table_name;
*/

-- 1. Get all records from movies table
SELECT * FROM movies;

-- 2. Get all records from actors table
SELECT * FROM actors;

-- 3.	Note that the SQL keywords are case-insensitive.
--		It means that SELECT is equivalent to select or Select.
--		By convention, we will use all the SQL keywords in uppercase to make the queries easier to read.

-- 4.	Important to note:
--		PostgreSQL evaluates the FROM clause before the SELECT clause in the SELECT statement

-- 5.	Is it a good practice to use * in SELECT?
--		NO. It is not. Because;
--		5.1	Database performance - Using * in a table with lots of columns might affect database performance
--		5.2 Application performance - Retrieving unnecessary data from the database increases the traffic
