--  Three types of Operators
--  Operators are special keywords in SQL that we use in conjunction with SQL clauses to
--  * Compare the values of fields,
--  * Select subsets of field,
--  * Perform arithmetic operations

--  Types of Operators

--1.    Comparison
--          Equal To                        =
--          Greater Than                    >
--          Less Than                       <
--          Greater Than or Equal To        >=
--          Less Than or Equal To           <=
--          Not Equal To                    <>

--2.    Logical
--          AND
--          OR
--          LIKE
--          IN
--          BETWEEN

--3.    Arithmetic
--          Addition
--          Subtraction
--          Division
--          Multiply
--          Modulo


--  These different types of operators can be combined to make more complex queries.



--  Using WHERE
--  WHERE clause allows us to add specific conditions to our queries.
--  Using WHERE, we can limit the results with only data that satisfies our conditions
--  Filter rows on data by running conditions
--  We use the WHERE clause in conjunction with operators (Comparison, Logical and Arithmetic)

--
/*
Syntax:
SELECT column_list FROM table_name WHERE conditions;
*/

--  With Operators ( AND | OR )
--  Use single condition

--1.    Get all English language movies
--          We will be filtering rows based on a Text value
--          When using text as criteria in the WHERE clause, the text value(s) must be surrounded by SINGLE quotes
--          (movie_lang = 'English')
SELECT * FROM movies WHERE movie_lang = 'English';

--2.    Get all Japanese language movies
SELECT * FROM movies WHERE movie_lang = 'Japanese';

--3.    Use multiple conditions
--          Using the AND and OR Operators with two separate fields
--          Get all English language movies and age certificate to 18.
SELECT * FROM movies WHERE movie_lang = 'English' AND age_certificate = '18';

--4.    Using logical OR operator
--          The OR operator allows you to find the records that match ANY of the criteria you ask for.

--          Get all English language OR Chinese movies
SELECT * FROM movies WHERE movie_lang = 'English' OR movie_lang = 'Chinese' ORDER BY movie_lang;

--5.    Get all English language AND director id equal to 10
SELECT * FROM movies WHERE movie_lang = 'English' AND director_id = 8;

--6.    Combining the AND and OR Conditions
--          Get all English OR Chinese movies AND movies with age_certificate equal to 12

--          Without parenthesis
SELECT *
FROM movies
WHERE
    movie_lang = 'English' OR movie_lang = 'Chinese'
    AND age_certificate = '12'
ORDER BY movie_lang;

--          With parenthesis (The correct way!)
SELECT *
FROM movies
WHERE
	(movie_lang = 'English' OR movie_lang = 'Chinese')
    AND age_certificate = '12'
ORDER BY movie_lang;

--7.    Can we use WHERE before FROM? The answer is NO.
SELECT *
FROM movies
WHERE -- WHERE can only be used after FROM
	movie_lang = 'English';


/*

SELECT *
WHERE
	movie_lang = 'English'
FROM movies; -- will result in a syntax error

*/

--8.    Can we use WHERE after ORDER BY? The answer is NO.
SELECT *
FROM movies
WHERE -- WHERE can only be used before ORDER BY
	age_certificate = '15'
ORDER BY movie_lang;

/*

SELECT *
FROM movies
ORDER BY movie_lang
WHERE
	age_certificate = '15'; -- Will result in a syntax error

*/

--9.    Order of execution with AND, OR operators

--          AND operator is processed first and the OR is processed second.
--          SQL processes the AND operator like MULTIPLICATION and the OR operator like ADDITION, unless you include parenthesis
--          Without parenthesis, the AND will be processed in the same way that 3*2+1 would equal 7, but 3*(2+1) would equal 9.
--          It is always better to just use parenthesis whenever you are using multiple operators so that it is clear to anyone else who reads your code.

--10.   Can we use column aliases with WHERE? The answer is NO
SELECT
    first_name,
    last_name AS surname
FROM actors
WHERE
    last_name = 'Allien'; -- aliases cannot be used with WHERE clause, this is the correct way

/*

SELECT
    first_name,
    last_name AS surname
FROM actors
WHERE
    surname = 'Allien'; -- will result in an ERROR

*/

--11.   What is the order of execution of WHERE clause
--          How SQL ececute WHERE in SELECT PostgreSQL evaluates the WHERE clause
--          after the FROM clause and before the SELECT and ORDER BY clause
--          FROM | WHERE | SELECT | ORDER BY

/*                                      EXECUTION ORDER                         */
SELECT *                        --          Third to execute
FROM movies                     -- First to execute
WHERE                           --      Second to execute
    movie_lang = 'English'
ORDER BY                        --              Fourth to execute
    movie_lang DESC;