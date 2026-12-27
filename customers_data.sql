CREATE TABLE customers (
	customer_id SERIAL PRIMARY KEY,
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	email VARCHAR(150),
	age INT
);

INSERT INTO customers (first_name, last_name, email, age)
VALUES ('Julius', 'Mwangi', 'j@m.com', 30);

INSERT INTO customers (first_name, last_name)
VALUES
	('Julius', 'Mwangi'),
	('Grace', 'Njeri'),
	('Peter', 'Njuguna'),
	('Olivia', 'Wanja');

INSERT INTO customers (first_name)
VALUES
	('Bill''O Sullivan');

SELECT * FROM customers;