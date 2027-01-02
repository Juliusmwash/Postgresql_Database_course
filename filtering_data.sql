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


--A.  Logical Operators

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


--B.    Comparison Operators

--          Equal To                        =
--          Greater Than                    >
--          Less Than                       <
--          Greater Than or Equal To        >=
--          Less Than or Equal To           <=
--          Not Equal To                    <>

--  They are generally used largely with numeric data types, but we can use operators with other types too!
--1.    Get all movies where movie length is greater than 100
SELECT *
FROM movies
WHERE
    movie_length > 100
ORDER BY movie_length;

--2.    Get all movies where movie length is greater than or equal to 100
SELECT *
FROM movies
WHERE
    movie_length >= 100
ORDER BY movie_length;

--3.    Get all movies where movie length is less than 100
SELECT *
FROM movies
WHERE
    movie_length < 100
ORDER BY movie_length;

--4.    Get all movies where movie length is less than or equal to 100
SELECT *
FROM movies
WHERE
    movie_length <= 100
ORDER BY movie_length;

--5.    Can we work with dates data types
--          When querying for dates, it is important to first take a look at how the date is stored in the table
--          you are querying. i.e YYYY-MM-DD or DD-MM-YYYY etc.

--          Get all movies where release date is greater than 2000
SELECT *
FROM movies
WHERE
    release_date > '1999-12-31'
ORDER BY release_date;


--6.    Can we get away without using quotes for dates? The answer is NO

--7.    How about using text data types (like VARCHAR etc.)
--          Get all movies which are greater than english language
SELECT *
FROM movies
WHERE
    movie_lang > 'English'
ORDER BY movie_lang;

--8.    Get all movies which are less than English language
SELECT *
FROM movies
WHERE
    movie_lang < 'English'
ORDER BY movie_lang;

--9.    Get all movies which are not in English language
--  <> and != operators

SELECT *
FROM movies
WHERE
    movie_lang <> 'English' -- Either <> or != operators can be used
ORDER BY movie_lang;

--10.   Can we omit quotes when using numerical values? The answer is yes
SELECT *
FROM movies
WHERE
    movie_length > 100      /* '100' will also work */
ORDER BY movie_length;



--  Using LIMIT to limit output records

/*

SELECT column_list
FROM
    table_name
ORDER BY column_name
LIMIT number;

*/

--1.    Get the top 5 biggest movies by movie length
SELECT *
FROM movies
ORDER BY
    movie_length DESC
LIMIT 5;

--2.    Get the top 5 oldest american directors
SELECT *
FROM directors
WHERE
	nationality = 'American'
ORDER BY
	date_of_birth DESC
LIMIT 5;

--3.    Get the top 10 youngest female actors
SELECT *
FROM actors
WHERE gender = 'F'
ORDER BY
	date_of_birth DESC
LIMIT 10;

--4.    Get the top 10 most domestic profitable movies
SELECT *
FROM movies_revenues
ORDER BY
	revenues_domestic DESC NULLS LAST
LIMIT 10;

--5.    Get the top 10 least domestic profitable movies
SELECT *
FROM movies_revenues
ORDER BY
	revenues_domestic /* ascending order is the default, ASC */
LIMIT 10;



--  Using OFFSET
--      LIMIT number OFFSET fromnumber

--6.    List 5 films starting from the fourth ordered by movie_id
SELECT *
FROM movies
ORDER BY
	movie_id
LIMIT 5 OFFSET 3;

--7.    List all top 5 movies after the top 5 highest domestic profits movies
SELECT *
FROM movies_revenues
ORDER BY
	revenues_domestic DESC NULLS LAST
LIMIT 5 OFFSET 5;



--  Using FETCH
--      * FETCH clause to retrieve a portion of rows returned by a query
--      * FETCH clause was introduced in SQL 2008
--      * FETCH clause is functionally equivalent to the LIMIT clause
--      You should use the FETCH clause because it follows the standard SQL

/*

OFFSET start { ROW | ROWS }
FETCH { FIRST | NEXT } [ row_count ] { ROW | ROWS } ONLY

*/

--  * The OFFSET start is an integer that must be zero or positive. By default start is 0
--  * In case the start is greater than the number of rows in the result set, no rows are returned

--1.    Get first row of movies table
SELECT *
FROM movies
FETCH FIRST 1 ROW ONLY;

--2.    Get the top 5 biggest movies by movie length
SELECT *
FROM movies
ORDER BY
    movie_length DESC
FETCH FIRST 5 ROWS ONLY;

--3.    Get the top 5 oldest american directors
SELECT *
FROM directors
WHERE
    nationality = 'American'
ORDER BY
    date_of_birth
FETCH FIRST 5 ROWS ONLY;

--4.    Get the top 10 youngest female actors
SELECT *
FROM actors
WHERE
    gender = 'F'
ORDER BY
    date_of_birth DESC
FETCH FIRST 10 ROWS ONLY;

--5.    Get first 5 movies from the 5th record onwards by long movie length
SELECT *
FROM movies
ORDER BY
    movie_length DESC
OFFSET 4 ROWS
FETCH NEXT 5 ROWS ONLY;

/*

--  ALSO VALID

SELECT *
FROM movies
ORDER BY
    movie_length DESC
FETCH NEXT 5 ROWS ONLY
OFFSET 4 ROWS;

*/

/*

For further information about FETCH refer to the file "FETCH_keyword_filtering.md"
    located inside the "Explanation_files" folder.

*/



--  Using IN and NOT IN
--      IN and NOT IN are used to check if a value matches or not matches in a list
--      returns true, false

--      value IN (value1, value2, ...)
--      value NOT IN (value1, value2, ...)

--      The IN operator returns true if the value matches any value in the list i.e., value1, value2, ...
--      The NOT IN operator returns true if th value does NOT match any value in the list i.e., value1, value2, ...

--1.    Get all movies for english, chinese and japanese languages

--  Using logical OR and comparison = operators
SELECT *
FROM movies
WHERE
	movie_lang = 'English'
	OR movie_lang = 'Chinese'
	OR movie_lang = 'Japanese'  /* repetition of OR operator */
ORDER BY
    movie_length DESC;

--  Using IN operator
SELECT *
FROM movies
WHERE
	movie_lang IN ('English', 'Chinese', 'Japanese')    /* Much cleaner since it has solved the earlier OR operator repetition */
ORDER BY
    movie_length DESC;

--2.    Get all movies where age certification is 18 and PG type
SELECT *
FROM movies
WHERE
	age_certificate IN ('18', 'PG')
ORDER BY
    age_certificate DESC;

--3.    Get all movies where director id is not 13 and 10
SELECT *
FROM movies
WHERE
	age_certificate NOT IN (13, 10)
ORDER BY
    age_certificate DESC;

--4.    Get all actors where actor_id is not 1, 2, 3, 4
SELECT *
FROM actors
WHERE
	actor_id NOT IN (1, 2, 3, 4)
ORDER BY
    actor_id;



--  Using BETWEEN and NOT BETWEEN
--      An operator to match a value against a range of values.
--      value BETWEEN low AND high
--      If the value is greater than or equal to the low value and less than or equal to the high value,
--      the expression returns true, otherwise, it returns false.

--1.    Get all actors where birth_date between 1991 and 1995
SELECT *
FROM actors
WHERE
	date_of_birth BETWEEN '1991-01-01' AND '1995-12-31'
ORDER BY
	date_of_birth;

--2.    Get all movies released between 1998 and 2002
SELECT *
FROM movies
WHERE
	release_date BETWEEN '1998-01-01' AND '2002-12-31'
ORDER BY
	release_date;

--3.    Get all movies where domestic revenue are between 100 and 300
SELECT *
FROM movies_revenues
WHERE
	revenues_domestic BETWEEN 100 AND 300
ORDER BY
	revenues_domestic;

--4.    Get all english movies where movie length is not between 100 and 200
SELECT *
FROM movies
WHERE
    movie_lang = 'English' AND
	movie_length NOT BETWEEN 100 AND 200
ORDER BY
	movie_length;



--  LIKE and ILIKE operators
--      Operators to query data using 'pattern matchings'
--      Returns true of false
--      Both let you search for patterns in strings by using two special characters:
--          %   Percent sign (%) matches any sequnece of zero or more characters
--          _ underscore sign (_) matches any single character

--      value LIKE pattern
--      value ILIKE pattern

--1.    Full character search
SELECT 'hello' LIKE 'hello';

--2.    Partial character search using '%'
SELECT 'hello' LIKE 'h%';       -- true
SELECT 'hello' LIKE '%e%';      -- true
SELECT 'hello' LIKE 'hell%';    -- true
SELECT 'hello' LIKE '%ll';      -- false

--3.    Single character search using '_'
SELECT 'hello' LIKE '_ello';

--4.    Checking occurence of search using '_'
SELECT 'hello' LIKE '__ll_';

--5.    Using % and _ together
SELECT 'hello' LIKE '%ll_';

--6.    Get all actors names where first name starting with 'A'
SELECT *
FROM actors
WHERE
    first_name LIKE 'A%'
ORDER BY
    first_name;

--7.    Get all actors names where last name ending with 'a'
SELECT *
FROM actors
WHERE
    last_name LIKE '%a'
ORDER BY
    last_name;

--8.    Get all actors names where first names with 5 characters only
SELECT *
FROM actors
WHERE
    first_name LIKE '_____'
ORDER BY
    first_name;

--9.    Get all actors names where first name contains 'l' on the second place
SELECT *
FROM actors
WHERE
    first_name LIKE '_l%'
ORDER BY
    first_name;

--10.   Is LIKE case-sensitive? The answer is YES
--  Get record from actors where actor name is 'Tim'
SELECT *
FROM actors
WHERE
    first_name LIKE 'Tim'
ORDER BY
    first_name;

--  Get record from actors where actor name is 'tim'
SELECT *
FROM actors
WHERE
    first_name LIKE 'tim'
ORDER BY
    first_name;

--11.   How about ILIKE , is this case-sensitive too? The answer is NO
--  Get record from actors where actor name is 'Tim'
SELECT *
FROM actors
WHERE
    first_name ILIKE 'Tim'
ORDER BY
    first_name;

--  Get record from actors where actor name is 'tim'
SELECT *
FROM actors
WHERE
    first_name ILIKE 'tim'
ORDER BY
    first_name;

--12.   Because LIKE and ILIKE search for patterns, performance on large databases can be slow. We can improve performance using indexes and more



--  Using IS NULL and IS NOT NULL keywords
--      IS NULL operator to check if a value is NULL.
--      IS NOT NULL operator to check if a value is NOT NULL.

--      NULL means missing information or not applicable.
--      Returns true or false

--      IS NULL in a WHERE clause would return only values that were null
--      IS NOT NULL would return only values that were not null

--      value IS NULL
--      value IS NOT NULL

/*

SELECT column_list FROM table_name WHERE column_name IS NULL;
SELECT column_list FROM table_name WHERE column_name IS NOT NULL;

*/

--1.    Find list of actors with missing birth date
SELECT *
FROM actors
WHERE
    date_of_birth IS NULL
ORDER BY
    date_of_birth;

--2.    Find list of actors with missing birth date or first name
SELECT *
FROM actors
WHERE
    date_of_birth IS NULL
    OR first_name IS NULL
ORDER BY
    date_of_birth;

--3.    Get list of movies where domestic revenue is NULL
SELECT *
FROM movies_revenues
WHERE
    revenues_domestic IS NULL;

--4.    Get list of movies where either domestic or international revenues IS NULL
SELECT *
FROM movies_revenues
WHERE
    revenues_domestic IS NULL
	OR revenues_international IS NULL
ORDER BY
	revenues_domestic NULLS FIRST,
	revenues_international NULLS FIRST;

--5.    Get list of movies where both domestic and international revenues are NULL
SELECT *
FROM movies_revenues
WHERE
    revenues_domestic IS NULL
	AND revenues_international IS NULL;

--6.    What are movies where domestic revenues are NOT NULL
SELECT *
FROM movies_revenues
WHERE
    revenues_domestic IS NOT NULL
ORDER BY revenues_domestic;

--7.    How about using the following instead of IS NULL
--  = NULL
SELECT *
FROM actors
WHERE
    date_of_birth = NULL
ORDER BY
    date_of_birth;                  -- won't work

--  = 'NULL'
SELECT *
FROM movies_revenues
WHERE
    revenues_domestic = 'NULL'
ORDER BY
    revenues_domestic;              -- won't work

--  = ''
SELECT *
FROM movies_revenues
WHERE
    revenues_domestic = ''
ORDER BY
    revenues_domestic;              -- won't work

--  = ' '
SELECT *
FROM actors
WHERE
    date_of_birth = ' '
ORDER BY
    date_of_birth;                  -- won't work