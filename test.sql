CREATE TABLE customers (
    customer_id INT,
    first_name TEXT,
    last_name TEXT,
    age INT,
    city TEXT,
    signup_date DATE,
    purchases INT,
    total_spent DECIMAL(10,2)
);

\copy customers
FROM 'C:/Users/OWNER/Downloads/customers.csv'
DELIMITER ','
CSV HEADER;