# Sales Inventory Database Assignment

## Overview

This assignment covers advanced SQL concepts including **DDL**, **DML**, **Filtering**, **Aggregation**, **Subqueries**, **CTEs**, and **Window Functions**. The database manages a sales inventory system with customers, products, and sales transactions.

---

## Database Structure

### Tables

| Table | Description | Primary Key |
|-------|-------------|-------------|
| `Customers` | Customer information | `customer_id` |
| `Products` | Product inventory | `product_id` |
| `Sales` | Sales transactions | `sale_id` |

### Sample Table Structures

#### Customers
| Column | Type | Constraints |
|--------|------|-------------|
| customer_id | INT | PRIMARY KEY |
| customer_name | VARCHAR(100) | NOT NULL |
| email | VARCHAR(100) | UNIQUE |
| membership_status | VARCHAR(50) | - |
| registration_date | DATE | - |
| city | VARCHAR(50) | - |
| country | VARCHAR(50) | - |

#### Products
| Column | Type | Constraints |
|--------|------|-------------|
| product_id | INT | PRIMARY KEY |
| product_name | VARCHAR(100) | NOT NULL |
| category | VARCHAR(50) | - |
| price | DECIMAL(10,2) | - |
| stock | INT | - |

#### Sales
| Column | Type | Constraints |
|--------|------|-------------|
| sale_id | INT | PRIMARY KEY |
| customer_id | INT | FOREIGN KEY |
| product_id | INT | FOREIGN KEY |
| quantity | INT | - |
| sale_date | DATE | - |

---

## SQL Concepts Covered



### 1. Filtering with WHERE

| Operator | Example |
|----------|---------|
| `=` | `category = 'Electronics'` |
| `>` | `price > 500` |
| `>=` | `quantity >= 10` |
| `BETWEEN` | `price BETWEEN 100 AND 500` |
| `IN` | `category IN ('Electronics', 'Appliances')` |
| `LIKE` | `product_name LIKE '%Phone%'` |
| `NOT IN` | `category NOT IN ('A', 'B')` |

### 2. Aggregation

| Function | Purpose |
|----------|---------|
| `COUNT()` | Count records |
| `SUM()` | Sum values |
| `AVG()` | Average values |
| `MAX()` | Maximum value |
| `MIN()` | Minimum value |

### 3. GROUP BY & HAVING

```sql
SELECT category, SUM(price) AS total
FROM Products
GROUP BY category
HAVING SUM(price) > 1000;
```

### 4. JOINs

| Join Type | Purpose |
|----------|---------|
| `INNER JOIN` | Matching records from both tables |
| `LEFT JOIN` | All from left, matching from right |
| `RIGHT JOIN` | All from right, matching from left |
| `FULL JOIN` | All records from both |
| `SELF JOIN` | Join table to itself |

### 5. Subqueries

```sql
-- Products above average price
SELECT product_name, price
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);
```

### 6. CTEs (Common Table Expressions)

```sql
WITH CustomerSpending AS (
    SELECT customer_id, SUM(quantity * price) AS total
    FROM Sales s
    JOIN Products p ON s.product_id = p.product_id
    GROUP BY customer_id
)
SELECT * FROM CustomerSpending WHERE total > 500;
```

### 7. Window Functions

| Function | Purpose |
|----------|---------|
| `ROW_NUMBER()` | Unique sequential number |
| `RANK()` | Rank with gaps |
| `DENSE_RANK()` | Rank without gaps |
| `LAG()` | Previous row value |
| `LEAD()` | Next row value |
| `SUM() OVER()` | Running total |
| `AVG() OVER()` | Moving average |
| `NTILE()` | Divide into groups |

---

## Key Queries Examples

### Basic Filtering

```sql
-- All products priced above 500
SELECT * FROM Products WHERE price > 500;

-- Products in specific categories
SELECT * FROM Products WHERE category IN ('Electronics', 'Appliances');
```

### Aggregation

```sql
-- Total sales per product
SELECT product_id, SUM(quantity) AS total_sold
FROM Sales
GROUP BY product_id;
```

### Subqueries

```sql
-- Customers who spent more than average
SELECT customer_name, total_spent
FROM (
    SELECT c.customer_name, SUM(s.quantity * p.price) AS total_spent
    FROM Customers c
    JOIN Sales s ON c.customer_id = s.customer_id
    JOIN Products p ON s.product_id = p.product_id
    GROUP BY c.customer_name
) spending
WHERE total_spent > (SELECT AVG(total_spent) FROM spending);
```

### CTEs

```sql
-- Products ranked by sales
WITH ProductSales AS (
    SELECT product_id, SUM(quantity) AS total_qty
    FROM Sales
    GROUP BY product_id
)
SELECT p.product_name, ps.total_qty,
       RANK() OVER (ORDER BY ps.total_qty DESC) AS rank
FROM Products p
JOIN ProductSales ps ON p.product_id = ps.product_id;
```

### Window Functions

```sql
-- Rank customers by total spending
SELECT c.customer_name, 
       SUM(s.quantity * p.price) AS total_spent,
       RANK() OVER (ORDER BY SUM(s.quantity * p.price) DESC) AS rank
FROM Customers c
JOIN Sales s ON c.customer_id = s.customer_id
JOIN Products p ON s.product_id = p.product_id
GROUP BY c.customer_name;
```

---

## Learning Objectives

-  Understand DDL vs DML commands
-  Create and modify database tables
-  Insert, update, and delete data
-  Filter using WHERE clause operators
-  Use aggregate functions with GROUP BY
-  Apply HAVING for group filtering
-  Write subqueries (scalar, derived table, correlated)
-  Use CTEs for complex queries
-  Apply window functions (RANK, LEAD, LAG, etc.)
-  Compare subqueries vs CTEs

---

## Common Issues & Solutions

| Issue | Solution |
|-------|---------|
| Subquery returns multiple rows | Use IN or EXISTS |
| Correlated subquery slow | Use CTE or JOIN |
| Window function syntax error | Add OVER() clause |
| NULL values in calculations | Use COALESCE() |
| Date comparison fails | Check date format |

---

## Quick Reference

### Window Functions Syntax

```sql
function() OVER (
    PARTITION BY column
    ORDER BY column
    ROWS BETWEEN n PRECEDING AND FOLLOWING
)
```

### CTE Syntax

```sql
WITH cte_name AS (
    SELECT ...
)
SELECT ... FROM cte_name;
```

### Subquery Syntax

```sql
SELECT ... WHERE column = (SELECT ...);
```

---

