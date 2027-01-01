In PostgreSQL, `DISTINCT` and `DISTINCT ON` are used to **remove duplicate rows from query results**, but they work differently.

The easiest way to understand them is through examples.

# 1. Understanding DISTINCT

`DISTINCT` returns only **unique rows** from your query results.

Suppose you have a table called `employees`:

| id | name | department |
|---|---|---|
| 1 | John | IT |
| 2 | Mary | HR |
| 3 | Peter | IT |
| 4 | Alice | HR |
| 5 | James | Finance |

### Example 1: Get unique departments

```sql
SELECT DISTINCT department
FROM employees;
```

Result:

| department |
|---|
| IT |
| HR |
| Finance |

Even though IT and HR appear multiple times, they are returned only once.

### Example 2: DISTINCT on multiple columns

```sql
SELECT DISTINCT department, name
FROM employees;
```

Here, PostgreSQL checks for duplicate combinations of `department` and `name`.

For example, imagine this table:

| id | name | department |
|---|---|---|
| 1 | John | IT |
| 2 | Mary | HR |
| 3 | John | IT |
| 4 | Peter | IT |

Query:

```sql
SELECT DISTINCT department, name
FROM employees;
```

Result:

| department | name |
|---|---|
| IT | John |
| HR | Mary |
| IT | Peter |

**Important:** `DISTINCT` applies to the entire selected combination, not each column independently.

For example:

```sql
SELECT DISTINCT department, name
FROM employees;
```

does not mean "get unique departments and unique names separately."

It means "get unique department-name combinations."

### Example 3: DISTINCT with COUNT

Suppose you want to know how many different departments exist.

```sql
SELECT COUNT(DISTINCT department)
FROM employees;
```

Result:

```text
3
```

This counts unique department values.

---

# 2. Understanding DISTINCT ON

`DISTINCT ON` is a PostgreSQL-specific feature.

It allows you to **get one row per group of values, while choosing which row you want to keep.**

This is where it becomes more powerful than regular `DISTINCT`.

Imagine you have a `products` table:

| id | product_name | category | price |
|---|---|---|---|
| 1 | iPhone 13 | Phones | 500 |
| 2 | iPhone 14 | Phones | 700 |
| 3 | Samsung S23 | Phones | 650 |
| 4 | HP Laptop | Computers | 900 |
| 5 | Dell Laptop | Computers | 800 |
| 6 | Lenovo Laptop | Computers | 750 |

Suppose you want:

**One product per category, specifically the cheapest product in each category.**

Using regular `DISTINCT` won't easily accomplish this because you need to decide which row to keep.

This is where `DISTINCT ON` comes in.

### Example 1: Get the cheapest product per category

```sql
SELECT DISTINCT ON (category)
    id,
    product_name,
    category,
    price
FROM products
ORDER BY category, price ASC;
```

Result:

| id | product_name | category | price |
|---|---|---|---|
| 4 | HP Laptop | Computers | 900 |
| 6 | Lenovo Laptop | Computers | 750 |
| 1 | iPhone 13 | Phones | 500 |

Actually, the correct result is:

| id | product_name | category | price |
|---|---|---|---|
| 6 | Lenovo Laptop | Computers | 750 |
| 1 | iPhone 13 | Phones | 500 |

Why?

Let's break it down.

**Step 1: `DISTINCT ON (category)`**

```sql
DISTINCT ON (category)
```

This tells PostgreSQL:

"Return only one row for each unique category."

**Step 2: `ORDER BY category, price ASC`**

```sql
ORDER BY category, price ASC
```

This tells PostgreSQL:

1. Group the rows by category in the sorted result.
2. Within each category, put the cheapest product first.

**Step 3: PostgreSQL keeps the first row per category**

For Computers:

| product_name | price |
|---|---|
| Lenovo Laptop | 750 |
| Dell Laptop | 800 |
| HP Laptop | 900 |

It keeps Lenovo Laptop.

For Phones:

| product_name | price |
|---|---|
| iPhone 13 | 500 |
| Samsung S23 | 650 |
| iPhone 14 | 700 |

It keeps iPhone 13.

**The key concept is that `DISTINCT ON` keeps the first row in each group according to your `ORDER BY`.**

---

# 3. A more practical example: Get the latest order per customer

Imagine an `orders` table:

| id | customer_id | order_date | amount |
|---|---|---|---|
| 1 | 101 | 2025-01-10 | 200 |
| 2 | 102 | 2025-01-12 | 150 |
| 3 | 101 | 2025-02-05 | 300 |
| 4 | 103 | 2025-02-08 | 400 |
| 5 | 102 | 2025-03-01 | 250 |
| 6 | 101 | 2025-03-10 | 500 |

Suppose you want to retrieve **each customer's most recent order**.

You can write:

```sql
SELECT DISTINCT ON (customer_id)
    id,
    customer_id,
    order_date,
    amount
FROM orders
ORDER BY customer_id, order_date DESC;
```

Result:

| id | customer_id | order_date | amount |
|---|---|---|---|
| 6 | 101 | 2025-03-10 | 500 |
| 5 | 102 | 2025-03-01 | 250 |
| 4 | 103 | 2025-02-08 | 400 |

Why does this work?

```sql
DISTINCT ON (customer_id)
```

Means: Keep one order per customer.

```sql
ORDER BY customer_id, order_date DESC
```

Means: Sort each customer's orders from newest to oldest.

PostgreSQL then keeps the first order for each customer.

This is a very common real-world use case for `DISTINCT ON`.

---

# 4. DISTINCT vs DISTINCT ON

Here is the main difference:

| Feature | DISTINCT | DISTINCT ON |
|---|---|---|
| Removes duplicate rows | Yes | Yes, based on specified columns |
| Returns unique combinations | Yes | One row per specified group |
| Lets you choose which row to keep | No | Yes, using ORDER BY |
| PostgreSQL-specific | No | Yes |
| Requires ORDER BY | No | Usually used with ORDER BY to control which row is kept |

Consider this example.

### Using DISTINCT

```sql
SELECT DISTINCT customer_id
FROM orders;
```

Result:

| customer_id |
|---|
| 101 |
| 102 |
| 103 |

You only get unique customer IDs.

### Using DISTINCT ON

```sql
SELECT DISTINCT ON (customer_id)
    customer_id,
    order_date,
    amount
FROM orders
ORDER BY customer_id, order_date DESC;
```

Result:

| customer_id | order_date | amount |
|---|---|---|
| 101 | 2025-03-10 | 500 |
| 102 | 2025-03-01 | 250 |
| 103 | 2025-02-08 | 400 |

You get one complete order record for each customer, specifically their latest order.

**That's the important distinction: `DISTINCT` removes duplicate values or combinations, while `DISTINCT ON` lets you select one particular row from each group.**

# 5. Important rule about DISTINCT ON

In PostgreSQL, the expressions in `DISTINCT ON` must match the leftmost expressions in `ORDER BY`.

For example, this is valid:

```sql
SELECT DISTINCT ON (customer_id)
    customer_id,
    order_date,
    amount
FROM orders
ORDER BY customer_id, order_date DESC;
```

But this is invalid:

```sql
SELECT DISTINCT ON (customer_id)
    customer_id,
    order_date,
    amount
FROM orders
ORDER BY order_date DESC;
```

Because `customer_id` is not the leftmost `ORDER BY` expression.

You can also use multiple expressions:

```sql
SELECT DISTINCT ON (customer_id, amount)
    customer_id,
    amount,
    order_date
FROM orders
ORDER BY customer_id, amount, order_date DESC;
```

This returns one row for each unique combination of `customer_id` and `amount`.

# 6. What if you want the latest order overall?

The `ORDER BY` inside `DISTINCT ON` controls which row gets selected, but it also controls the overall result ordering.

If you want to select the latest order per customer and then display those orders from newest to oldest overall, use a subquery:

```sql
SELECT *
FROM (
    SELECT DISTINCT ON (customer_id)
        id,
        customer_id,
        order_date,
        amount
    FROM orders
    ORDER BY customer_id, order_date DESC
) AS latest_orders
ORDER BY order_date DESC;
```

Now the inner query selects the latest order per customer, and the outer query sorts those selected orders by date.

---

### A simple way to remember

- `DISTINCT` → Give me unique values or unique combinations.
- `DISTINCT ON` → Give me one row per group, and let me decide which row to keep.