SELECT * FROM customers;

 -- 1. Customers from Toronto
SELECT * 
FROM customers
WHERE city = 'Toronto';

-- 2. Customers signed up after Jan 1, 2023
SELECT * 
FROM customers
WHERE signup_date > '2023-01-01';

-- 3. First/last names of customers with more than 8 purchases
SELECT first_name, last_name
FROM customers
WHERE purchases > 8;

-- 4. Oldest customer and their city
SELECT first_name, last_name, age, city
FROM customers
ORDER BY age DESC
LIMIT 1;

-- 5. Top 3 customers by total spending
SELECT first_name, last_name, total_spent
FROM customers
ORDER BY total_spent DESC
LIMIT 3;

-- 6. Calculate the average spending per customer
SELECT AVG(total_spent) as avg_spending
FROM customers;

-- 7. Average purchases by city
SELECT city, AVG(purchases) as avg_purchases
FROM customers
GROUP BY city
ORDER BY avg_purchases DESC;

-- 8. Count how many cusotmers signed up in each year
SELECT EXTRACT(YEAR FROM signup_date) as year, COUNT(*) as num_customers
FROM customers
GROUP BY year
ORDER BY year; -- ascending order


-- 9. Customers whose average spend per purchase is greater than 100
SELECT first_name, last_name, total_spent, purchases,(total_spent / purchases) AS avg_spent
FROM customers
WHERE (total_spent / purchases) > 100
ORDER BY avg_spent DESC; 

-- 10. Cities with avg age > 35
SELECT city, AVG(age) AS avg_age
FROM  customers
GROUP BY city
HAVING AVG(age) > 35
ORDER BY avg_age DESC;

-- 11. Rank customers by total spent within each city 
SELECT first_name, last_name, city, total_spent,
RANK () OVER(PARTITION BY city ORDER BY total_spent DESC) AS city_rank
FROM customers;

-- 12. Customers who spent more than average spending of all customers
SELECT first_name, last_name, total_spent
FROM customers 
WHERE total_spent > (SELECT AVG(total_spent) FROM customers); 






