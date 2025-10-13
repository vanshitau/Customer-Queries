# Customer Queries
## Overview
This project focuses on the fundamentals of SQL, where queries are written to extract meaningful information from a relational database. The project uses two datasets — ```customers.csv``` and ```orders.csv``` — to simulate a real-world business environment involving customer and order information.

## Objective
* Understand and apply basic SQL concepts
* Perform data extraction, filtering, and aggregation using SQL queries
* Gain hands-on experience with relational databases

## Dataset
Dataset #1 - ```customers.csv```

It contains sample information, including:
* ```customer_id``` - Unique identifier for each customer
* ```first_name```/```last_name``` - Customer names
* ```age``` - Customer age
* ```city``` - Customer location
* ```signup_date``` - Transaction date
* ```purchases``` - Number of purchases made
* ```total_spent``` - Total amount spent

Dataset #2 - ```orders.csv```

It contains sample information, including:
* ```order_id``` - Unique order identifier
* ```customer_id``` - References the customer who placed the order
* ```amount``` - Total purchase amount
* ```order_date``` - Date of the order

## Concepts Covered
* ```SELECT```, ```FROM```, ```WHERE```, ```ORDER BY``` - Retrieve and organize data from one or more tables.
* ```AND```, ```OR``` and comparison operators - Refine query results based on multiple conditions.
* ```GROUP BY``` and ```HAVING``` - Summarize data and apply conditions to grouped result.
* ```ORDER BY``` and ```LIMIT``` - Sort and restrict the number of returned records.
* ```JOIN``` operations - Combine data from multiple related tables (ie. customers and orders).
*  ```RANK()``` window function - Rank records based on numeric values (ie. ranking customers by total amount spent).
*   ```CASE``` statements - Apply conditional logic to categorize or transform data within queries.
 
## Sample Queries
```sql
-- Find the average, minimum, and maximum total_spent for each city
SELECT city,
AVG(total_spent) AS avg_spent,
MIN(total_spent) AS min_spent,
MAX(total_spent) AS max_spent
FROM customers
GROUP BY city;
```
```sql
-- Rank customers by the total amount spent
SELECT c.customer_id, c.first_name, c.last_name, c.city, SUM(o.amount) as total_amount,
RANK() OVER(PARTITION BY c.city ORDER BY SUM(o.amount) DESC) AS rank_in_city
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
```
```sql
-- Categorize customers into tiers based in their spending
SELECT customer_id, first_name, last_name, total_spent,
CASE 
    WHEN total_spent < 1000 THEN 'Tier 1'
    WHEN total_spent BETWEEN 1000 AND 5000 THEN 'Tier 2'
    ELSE 'Tier 3'
END AS spending_tier
FROM customers;
```

## Future Enhancements
* Add additional datasets (ie. products, payments). 
* Create visual dashboards based on SQL outputs.
* Integrate SQL queries with Python or Power BI for reporting.

  


