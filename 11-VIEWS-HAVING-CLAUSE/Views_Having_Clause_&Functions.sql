---------------------VIEWS, HAVING CLAUSE, GROUP BY ROLLUP & COALESCE-----------------------------------------

------------We will use SQL-Project-1 Database i.e., Customers, Orders, Product and Order Items------------


-----------------------//Adding VIEW for this below commands//----------------------------
CREATE VIEW Billing_Information AS

SELECT
c.cust_name AS Customer_name,
p.product_name, 
p.product_price,
oi.quantity,
(oi.quantity*p.product_price) AS Total_Billing_Amount,
o.order_date AS Date_of_purchase

FROM order_items oi 

JOIN products p 
ON p.product_id = oi.product_id

JOIN Orders o
ON o.order_id = oi.order_id

JOIN customers c
ON c.cust_id = o.cust_id;


----------------Reading a VIEW------------------
SELECT * FROM Billing_Information; 


-----------------//HAVING CLAUSE//---------------------------
SELECT customer_name, SUM(total_billing_amount) AS Total_Purchased_By_Customer FROM Billing_Information 
GROUP BY customer_name;

-----------Select customers who make purchase of more than 2000 rs---------------------
SELECT customer_name, SUM(total_billing_amount) AS Total_Purchased_By_Customer FROM Billing_Information 
GROUP BY customer_name
WHERE SUM(total_billing_amount) > 2000; ---Here while condition is in GROUP BY, WHERE doesn't work 

SELECT customer_name, SUM(total_billing_amount) AS Total_Purchased_By_Customer FROM Billing_Information 
GROUP BY customer_name
HAVING SUM(total_billing_amount) >2000;

------------//GROUP BY ROLLUP, COALESCE//-------------
SELECT customer_name, SUM(total_billing_amount) AS total_purchase_by_customer
FROM Billing_Information
GROUP BY ROLLUP(customer_name)
ORDER BY SUM(total_billing_amount);

------//With COALESCE//--------
SELECT 
COALESCE (customer_name, 'Total Amount of all customers purchases'),
SUM(total_billing_amount) AS total_purchase_by_customer
FROM Billing_Information
GROUP BY ROLLUP(customer_name)
ORDER BY SUM(total_billing_amount);