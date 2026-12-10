-----------------------------JOINS------------------------------
-------Here I practiced JOINS, and its types--------------

select * from customers;
select * from orders;


-----------//CROSS JOIN//---------------
----Will give as much combinations possible,----------
--gives everything-----------
select * from customers CROSS JOIN orders;


---------//INNER JOIN//-------------------
---Will give output where data is matched---------

----using normal way---------
select * from customers
INNER JOIN
orders
ON customers.cust_id = orders.cust_id;

----using alias------------
select * from customers c
INNER JOIN  
orders o
ON c.cust_id = o.cust_id;

--------INNER JOIN with GROUP BY----------

-----Count number of orders placed by each customers----------------
select customers.cust_name, COUNT(orders.order_id) AS number_of_orders from customers
INNER JOIN 
orders 
ON customers.cust_id = orders.cust_id
GROUP BY cust_name;

---------Count how much amount of orders-----------------
------have been placed by each customer----------------
select customers.cust_name, SUM(orders.order_amount) AS total_amount_of_orders 
from customers 
INNER JOIN 
orders 
ON customers.cust_id = orders.cust_id
GROUP BY cust_name;


----Count how much amount of orders---------------
---have been placed by each MAIL ID----------
select customers.cust_email, SUM(orders.order_amount) AS total_amount_of_orders 
from customers 
INNER JOIN 
orders 
ON customers.cust_id = orders.cust_id
GROUP BY cust_email;


-------------//LEFT JOIN//----------------
select * from customers
LEFT JOIN 
orders 
ON customers.cust_id = orders.cust_id;

-----Another way-----------
select * from customers a
LEFT JOIN 
orders b 
ON a. cust_id = b.cust_id;


-----------//RIGHT JOIN//------------------
select * from customers
RIGHT JOIN 
orders
ON customers.cust_id = orders.cust_id;




