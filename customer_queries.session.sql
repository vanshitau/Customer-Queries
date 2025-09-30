
-- Q1. Retrieve all customers who live in Toronto and have made more than 5 purchases.
SELECT customer_id, first_name, last_name, city, purchases
FROM customers
WHERE city = 'Toronto'
  AND purchases > 5;

-- Q2. Find the average, minimum, and maximum total_spent for each city.
SELECT city,
       AVG(total_spent) AS avg_spent,
       MIN(total_spent) AS min_spent,
       MAX(total_spent) AS max_spent
FROM customers
GROUP BY city;

-- Q3. Get the top 5 customers who have spent the most money overall.
SELECT customer_id, first_name, last_name, total_spent
FROM customers
ORDER BY total_spent DESC
LIMIT 5;

-- 4. Two tables - orders an customers - find the total amount spent per customer along with their name
SELECT c.customer_id, c.first_name, c.last_name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

--5. Customers who have spent more then $10000 total across all their orders
SELECT c.customer_id, c.first_name, c.last_name, SUM(o.amount) as total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(o.amount) > 10000;

-- 6. Customers who have spent more then $10000 in total
SELECT customer_id, first_name, last_name, total_spent 
FROM customers
WHERE total_spent > (SELECT AVG(total_spent) FROM customers); 

-- 7. Orders placed in the last 30 days
SELECT *
FROM orders
WHERE order_date >= CURRENT_DATE - INTERVAL '30 days'; 

--8. Rank customers by the total amount spent
SELECT c.customer_id, c.first_name, c.last_name, c.city, SUM(o.amount) as total_amount,
RANK() OVER(PARTITION BY c.city ORDER BY SUM(o.amount) DESC) AS rank_in_city
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city

-- 9. For each customer, show their orders along with a running total of their spending overtime
SELECT o.order_id, o.customer_id, o.order_date, o.amount, 
SUM(o.amount) OVER (PARTITION BY o.customer_id ORDER BY o.order_date ) AS running_total
FROM orders o;
-- 10. Cateorize customers into tiers based in their spending
SELECT customer_id, first_name, last_name, total_spent,
CASE 
    WHEN total_spent < 1000 THEN 'Tier 1'
    WHEN total_spent BETWEEN 1000 AND 5000 THEN 'Tier 2'
    ELSE 'Tier 3'
END AS spending_tier
FROM customers;