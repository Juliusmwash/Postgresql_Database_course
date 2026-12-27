-- INSERT DATA INTO A TABLE
--1. Create a test table called 'customers' with CREATE TABLE
-- customer_id, first_name, last_name, email, age
CREATE TABLE customers (
	customer_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	email VARCHAR(150),
	age INT
);


-- Insert data into a table
INSERT INTO customers (first_name, last_name, email, age)
VALUES ('Julius', 'Mwangi', 'j@m.com', 30);


-- INSERT MULTIPLE RECORDS INTO A TABLE
-- We separate data with ',' to add multiple insert record into a table
/*
INSERT INTO tablename (column1, column2)
VALUES
	('value1', 'value2'),
	('value3', 'value4'),
	('value5', 'value6');
*/
INSERT INTO customers (first_name, last_name)
VALUES
	('Julius', 'Mwangi'),
	('Grace', 'Njeri'),
	('Peter', 'Njuguna'),
	('Olivia', 'Wanja');


-- Insert a data with quotes
-- e.g How to add say first_name as "Bill'O Sullivan" in our customers table
INSERT INTO customers (first_name)
VALUES
	('Bill''O Sullivan');


-- Use 'RETURNING' to get info on returns rows

-- After the insert, lets return all rows
INSERT INTO customers (first_name)
VALUES
	('Nelson'),
	('Kariuki') RETURNING *;

-- After the insert, lets return a single column value
INSERT INTO customers (first_name)
VALUES
	('John'),
	('Ndirangu') RETURNING customer_id;


-- Update data into a table
/*
UPDATE tablename SET columnname = 'new_value' WHERE columnname = 'value';
*/
-- Update a single column
UPDATE customers
SET email = 'a3@b.com'
WHERE customer_id = 1;

-- Update multiple columns
UPDATE customers
SET email = 'a@4b.com', age = 35
WHERE customer_id = 1;


-- Use RETURNING to get updated rows
UPDATE customers
SET email = 'p@n.com', age = 9
WHERE customer_id = 4
RETURNING *;


-- Update all records in a table
/* Added the column 'is_enable' using the pgAdmin postgresql management tool */
UPDATE customers
SET is_enable = 'Y'
RETURNING *;


-- Delete records from a table

-- To delete records based on a condition
/*
DELETE FROM tablename
WHERE columnname = 'value'
*/
DELETE FROM customers
WHERE customer_id = 9
RETURNING *;

-- To delete all records
/*
DELETE FROM tablename
*/
DELETE FROM customers;


-- View the table data with SELECT
SELECT * FROM customers;


-- Using UPSERT
/*
1.	The idea is that when you insert a new row into the table, postgreSQL will update the row if it already exists, otherwise, it will insert the new row.
	That is why we call the action upsert (the combination of update and insert).

2.	Syntax
	INSERT INTO table_name (column_list) VALUES (value_list) ON CONFLICT target action;

3.	for 'action'

	ON CONFLICT

	DO NOTHING								means do nothing if the row already exists in the table.
	DO UPDATE SET column_1 = value_1		update some fields in the table
	WHERE condition

4.	This is similar to INSERT INTO... IF NOT EXIST
*/

-- Create sample table
CREATE TABLE t_tags (
	id SERIAL PRIMARY KEY,
	tag text UNIQUE,
	update_date TIMESTAMP DEFAULT NOW()
);

-- Insert some sample data
INSERT INTO t_tags (tag) VALUES ('Pen'), ('Pencil');

-- Lets view the data
SELECT * FROM t_tags;
-- Timestamp for pen:		2026-12-27 23:11:53.442789

-- Lets insert a record, on conflict do nothing
INSERT INTO t_tags (tag) VALUES ('Pen') ON CONFLICT (tag) DO NOTHING;
SELECT * FROM t_tags;
-- Timestamp for pen:		2026-12-27 23:11:53.442789

-- Lets insert a record, on conflict set new values
INSERT INTO t_tags (tag) VALUES ('Pen') ON CONFLICT (tag) DO UPDATE SET tag = EXCLUDED.tag || '1', update_date = NOW();
SELECT * FROM t_tags;
-- Timestamp for pen:		2026-12-27 23:25:50.530173

