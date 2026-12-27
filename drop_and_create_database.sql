-- Drop database if it exists
DROP DATABASE IF EXISTS database_name;

-- Create a database
CREATE DATABASE database_name;

CREATE DATABASE db_test;
DROP DATABASE IF EXISTS db_test;

CREATE DATABASE movies
	WITH
	OWNER = postgres
	ENCODING = 'utf8'
	CONNECTION LIMIT = -1;

