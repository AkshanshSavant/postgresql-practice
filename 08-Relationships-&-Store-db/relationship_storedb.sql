---------Here we will gain hands-on practical experience--------------------
----for RELATIONSHIPS by using E-Store Database example-------------------


----TABLE-1/ customers-----------------
CREATE TABLE customers
(
cust_id SERIAL PRIMARY KEY,
cust_name VARCHAR(100) NOT NULL,
cust_email VARCHAR(100) NOT NULL UNIQUE
)

---TABLE-2/ orders-----------------
CREATE TABLE orders
(
order_id SERIAL PRIMARY KEY,
order_date DATE NOT NULL,
order_amount INT NOT NULL, 
cust_id INT NOT NULL,
FOREIGN KEY (cust_id) REFERENCES
customers (cust_id)
);

------------INSERTING VALUES IN customers--------------
INSERT INTO customers(cust_name, cust_email)
values
('Raju', 'raju@example.com'),
('Sham', 'sham@example.com'),
('Paul', 'paul@example.com'),
('Alex', 'alex@example.com');

----READING customers TABLE--------------
SELECT * FROM customers;

--------INSERTING VALUES IN orders--------------------
INSERT INTO orders(order_date, order_amount, cust_id)
VALUES
('2024-01-01', 250, 1),
('2024-01-15', 300, 1),
('2024-02-01', 150, 2),
('2024-03-01', 450, 3),
('2024-04-04', 550, 2);

---READING orders TABLE----------------
SELECT * FROM orders;



