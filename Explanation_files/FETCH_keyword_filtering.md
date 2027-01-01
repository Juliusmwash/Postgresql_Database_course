# SQL Standard `FETCH` Clause Explained

The SQL standard `FETCH` clause is used to **retrieve a specific number of rows from a query result**.

It allows you to limit how many records a query returns, making it useful when working with large databases.

For example, imagine you have a `Students` table containing 1,000 students, but you only want to retrieve the first 5 students.

You can use `FETCH` to achieve this.

## 1. Basic Syntax

The SQL standard syntax is:

```sql
SELECT column_names
FROM table_name
ORDER BY column_name
OFFSET number_of_rows ROWS
FETCH NEXT number_of_rows ROWS ONLY;
```

Here's what each part means:

- `SELECT`: Specifies the columns you want.
- `FROM`: Specifies the table.
- `ORDER BY`: Determines the order in which rows are returned.
- `OFFSET`: Specifies how many rows to skip.
- `FETCH NEXT`: Specifies how many rows to retrieve.
- `ROWS ONLY`: Ensures that only the specified number of rows is returned.

## 2. Example: Fetch the First 5 Records

Suppose you have a table called `Students`:

| StudentID | Name | Age |
|---|---|---|
| 1 | John | 20 |
| 2 | Mary | 22 |
| 3 | Peter | 19 |
| 4 | Jane | 21 |
| 5 | David | 23 |
| 6 | Sarah | 20 |
| 7 | James | 24 |

To retrieve the first 5 students:

```sql
SELECT *
FROM Students
ORDER BY StudentID
FETCH FIRST 5 ROWS ONLY;
```

**Result:**

| StudentID | Name | Age |
|---|---|---|
| 1 | John | 20 |
| 2 | Mary | 22 |
| 3 | Peter | 19 |
| 4 | Jane | 21 |
| 5 | David | 23 |

Only 5 records are returned.

Notice that `FIRST` and `NEXT` can both be used.

These two queries are equivalent:

```sql
FETCH FIRST 5 ROWS ONLY;
```

```sql
FETCH NEXT 5 ROWS ONLY;
```

## 3. Understanding OFFSET and FETCH Together

You can combine `OFFSET` and `FETCH` to skip some records and retrieve others.

For example:

```sql
SELECT *
FROM Students
ORDER BY StudentID
OFFSET 3 ROWS
FETCH NEXT 2 ROWS ONLY;
```

**Explanation:**
1. `OFFSET 3 ROWS` skips the first 3 records.
2. `FETCH NEXT 2 ROWS ONLY` retrieves the next 2 records.

**Result:**

| StudentID | Name | Age |
|---|---|---|
| 4 | Jane | 21 |
| 5 | David | 23 |

This technique is commonly used in database pagination.

## 4. FETCH FIRST vs FETCH NEXT

Both keywords perform the same function.

| Keyword | Meaning |
|---|---|
| `FETCH FIRST 5 ROWS ONLY` | Retrieves the first 5 rows |
| `FETCH NEXT 5 ROWS ONLY` | Retrieves the next 5 rows |
 
The difference is mainly in readability:
- Use `FIRST` when retrieving the first set of records.
- Use `NEXT` when retrieving records after an `OFFSET`.

## 5. FETCH WITH TIES

SQL also supports `WITH TIES`, which allows additional rows when they have the same ordering value as the last selected row.

Example:

```sql
SELECT *
FROM Students
ORDER BY Age DESC
FETCH FIRST 3 ROWS WITH TIES;
```

If the third student and other students have the same age, those additional students are also included.

This means the query may return more than 3 rows. [PostgreSQL](https://www.postgresql.org/docs/current/sql-select.htm?utm_source=chatgpt.com)

## 6. FETCH vs LIMIT

You may encounter `LIMIT` when learning SQL.

They perform similar functions but use different syntax.

| FETCH | LIMIT |
|---|---|
| SQL standard syntax | Supported by several database systems |
| `FETCH FIRST 5 ROWS ONLY` | `LIMIT 5` |
| Can be combined with OFFSET | Can be combined with OFFSET |
| Supported by Oracle and PostgreSQL | Supported by PostgreSQL and MySQL |

Example:

**Using FETCH:**
```sql
SELECT *
FROM Students
ORDER BY StudentID
FETCH FIRST 5 ROWS ONLY;
```

**Using LIMIT:**
```sql
SELECT *
FROM Students
ORDER BY StudentID
LIMIT 5;
```

Both retrieve the first five records in PostgreSQL. [PostgreSQL](https://www.postgresql.org/docs/current/sql-select.htm?utm_source=chatgpt.com)

## 7. Important Points to Remember

1. `FETCH` limits the number of rows returned.
2. `FIRST` and `NEXT` are interchangeable.
3. `ROW` and `ROWS` are interchangeable.
4. `OFFSET` specifies the number of rows to skip.
5. `FETCH` is useful for pagination.
6. Always use `ORDER BY` when you need predictable results.

## 8. Test Your Understanding

Suppose you have a table called `Employees` with 100 records.

**Question 1:** Which SQL statement retrieves the first 10 employees?

A.
```sql
SELECT * FROM Employees
FETCH FIRST 10 ROWS ONLY;
```

B.
```sql
SELECT * FROM Employees
FETCH FIRST 10 COLUMNS ONLY;
```

C.
```sql
SELECT * FROM Employees
OFFSET 10 ROWS;
```

**Question 2:** What does this query do?

```sql
SELECT *
FROM Employees
ORDER BY Salary DESC
OFFSET 5 ROWS
FETCH NEXT 10 ROWS ONLY;
```

**Answer:**
- It sorts employees by salary from highest to lowest.
- It skips the first 5 employees.
- It retrieves the next 10 employees.

**In simple terms:** `FETCH` tells SQL how many rows you want to retrieve, while `OFFSET` tells SQL how many rows to skip first.




In PostgreSQL, **`FETCH` is used with cursors to retrieve rows from a query result set a few rows at a time**, rather than retrieving all the rows at once.

This is particularly useful when working with large datasets.

## 1. What is a cursor?

A cursor is a database object that allows you to move through the results of a SQL query one row or a group of rows at a time.

Think of a cursor like a pointer that moves through a list of records.

For example, suppose you have an `employees` table:

| id | name | salary |
|---|---|---|
| 1 | John | 30000 |
| 2 | Mary | 40000 |
| 3 | Peter | 35000 |
| 4 | Alice | 50000 |
| 5 | James | 45000 |

Instead of retrieving all five employees at once, you can use a cursor to retrieve them in smaller batches.

## 2. Basic syntax of FETCH

```sql
FETCH [ direction ] [ count ] FROM cursor_name;
```

Where:

- `FETCH` – Retrieves rows from the cursor.
- `direction` – Specifies the direction in which to move.
- `count` – Specifies the number of rows to retrieve.
- `cursor_name` – The name of the cursor.

## 3. Example: Using FETCH with a cursor

Let's walk through an example.

**Step 1: Begin a transaction**

```sql
BEGIN;
```

**Step 2: Declare a cursor**

```sql
DECLARE emp_cursor CURSOR FOR
SELECT * FROM employees;
```

This creates a cursor named `emp_cursor` that points to the results of the employees query.

**Step 3: Fetch rows**

```sql
FETCH 2 FROM emp_cursor;
```

This retrieves the next two rows from the cursor.

Expected result:

| id | name | salary |
|---|---|---|
| 1 | John | 30000 |
| 2 | Mary | 40000 |

**Step 4: Fetch the next two rows**

```sql
FETCH 2 FROM emp_cursor;
```

Expected result:

| id | name | salary |
|---|---|---|
| 3 | Peter | 35000 |
| 4 | Alice | 50000 |

Notice that the cursor automatically moves forward after fetching rows.

**Step 5: Fetch the remaining row**

```sql
FETCH 2 FROM emp_cursor;
```

Expected result:

| id | name | salary |
|---|---|---|
| 5 | James | 45000 |

Only one row is returned because there is only one row remaining.

**Step 6: Close the cursor**

```sql
CLOSE emp_cursor;
```

**Step 7: End the transaction**

```sql
COMMIT;
```

## 4. Different FETCH directions

PostgreSQL supports several ways of fetching rows.

| FETCH command | Meaning |
|---|---|
| `FETCH NEXT FROM cursor_name;` | Retrieves the next row. |
| `FETCH PRIOR FROM cursor_name;` | Retrieves the previous row. |
| `FETCH FIRST FROM cursor_name;` | Retrieves the first row. |
| `FETCH LAST FROM cursor_name;` | Retrieves the last row. |
| `FETCH 5 FROM cursor_name;` | Retrieves the next five rows. |
| `FETCH ALL FROM cursor_name;` | Retrieves all remaining rows. |
| `FETCH BACKWARD FROM cursor_name;` | Moves backward one row. |
| `FETCH BACKWARD 3 FROM cursor_name;` | Retrieves three rows backward. |

**Important:** `PRIOR`, `FIRST`, `LAST`, and backward fetching require a cursor that supports backward scrolling, such as one declared using `SCROLL`.

For example:

```sql
DECLARE emp_cursor SCROLL CURSOR FOR
SELECT * FROM employees;
```

Now you can move both forward and backward through the result set.

## 5. Understanding how FETCH moves

Imagine the cursor contains these records:

```text
John → Mary → Peter → Alice → James
```

Suppose you execute:

```sql
FETCH 2 FROM emp_cursor;
```

The cursor retrieves:

```text
John, Mary
```

Its position is now after Mary.

Next:

```sql
FETCH NEXT FROM emp_cursor;
```

It retrieves:

```text
Peter
```

Next:

```sql
FETCH PRIOR FROM emp_cursor;
```

It retrieves:

```text
Peter
```

Why Peter again?

Because `FETCH PRIOR` moves the cursor backward relative to its current position and retrieves the row immediately before that position.

## 6. Why use FETCH in PostgreSQL?

The main advantages include:

1. **Memory efficiency:** You can process large query results in smaller batches.
2. **Better control:** You decide how many rows to retrieve at a time.
3. **Navigation:** You can move forward or backward through query results when using a scrollable cursor.
4. **Large datasets:** It can be useful when processing thousands or millions of records incrementally.

## 7. Complete example

Here is a complete PostgreSQL example:

```sql
BEGIN;

-- Create a cursor
DECLARE emp_cursor CURSOR FOR
SELECT * FROM employees
ORDER BY id;

-- Retrieve the first two employees
FETCH 2 FROM emp_cursor;

-- Retrieve the next two employees
FETCH 2 FROM emp_cursor;

-- Retrieve the remaining employees
FETCH ALL FROM emp_cursor;

-- Close the cursor
CLOSE emp_cursor;

COMMIT;
```

### 8. Difference between FETCH and SELECT

| SELECT | FETCH |
|---|---|
| Retrieves query results directly. | Retrieves rows through a cursor. |
| Usually returns the complete result set. | Can retrieve a specified number of rows. |
| Does not require a cursor. | Requires a declared cursor. |
| Can be used independently. | Normally used within a transaction. |

### Key takeaway

Remember these three cursor commands:

- **DECLARE** – Creates a cursor.
- **FETCH** – Retrieves rows from the cursor.
- **CLOSE** – Closes the cursor.

Think of it this way:

**DECLARE → FETCH → FETCH → FETCH → CLOSE**

`FETCH` essentially allows you to control how you read through the results of a SQL query, one row or a batch of rows at a time.