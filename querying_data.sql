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



--  Selecting specific columns/fields from a table

--  Use explicit column names in SELECT statement
/*
Syntax:
SELECT column1 , column2 FROM table_name;
*/

--1.    Get first_name from actors table
SELECT first_name FROM actors;

--2.    Get first_name, last_name from actors table
SELECT first_name, last_name FROM actors;

--3.    Get movie_name, movie_lang form movies table
SELECT movie_name, movie_lang FROM movies;

--4.    Using explicit columns is a good practice and produce less load on server end.



--  Adding ALIAS to a column name
--  Often the technical language of the database will differ from the common language of a business.

--1.    Lets get all records from actors table, and review it from non-technical reader point of view
SELECT * FROM actors;

--2.    Make an alias for first_name as firstName of actors table
/*
Syntax:
SELECT column AS alias_name FROM table_name;
*/
SELECT first_name AS firstName FROM actors; -- Case insensitive
SELECT first_name AS "firstName" FROM actors;

--3.    Column aliases that contain spaces, we will use quotes.
--      Make an alias for firs_name as 'First name' of actors table.

--      * We are making a column with much better readability with a text vs column name
--      * We are using quotes to when we have more than one word
--      * If mixed-case letters or special symbols, or spaces are required, quotes must be used.
SELECT first_name AS "First Name" FROM actors;

--4.    Make alias for movie_name as 'Movie Name' and movie_lang as 'Language' of movies table
SELECT movie_name AS "Movie Name", movie_lang AS "Language" FROM movies;

--5.    The AS keyword is optional.
SELECT movie_name "Movie Name", movie_lang "Language" FROM movies;

--6.    Can single quotes be used when making an alias?
--      e.g. Make an alias for first_name as 'First Name' of actors table.
SELECT first_name 'First Name' FROM actors; /* Syntax error */

--  Column aliases can be used for derived columns.
--  Using aliases is always helpful if you want to make your query to be more presentable and readable!



--  Assigning column alias to an expression
--1.    Lets get first_name, last_name from actors table
SELECT first_name, last_name FROM actors;

--2.    Can we combine first_name, last_name columns together to make "Full Name"?
--      Yes. Using Expressions.
--      We will use || as the concatenating operator
SELECT first_name || ' ' || last_name FROM actors;

--3.    Now lets make an alias from previous expression
SELECT first_name || ' ' || last_name AS "Full Name" FROM actors;

--4.    Can I just use expressions to get output without using a table column?
--      Yes. You can.
SELECT 20 / 2;
SELECT 10 * 3;
SELECT 2 + 2;
SELECT 'Julius' || ' ' || 'Mwangi';


