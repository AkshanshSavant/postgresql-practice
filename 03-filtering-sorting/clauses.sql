select * from employee_table;


----WHERE CLAUSES-------------

----RELATIONAL OPERATORS--------- (> , < , >= , <= , =, !=)

select * from employee_table
where dept = 'HR';

select * from employee_table
where salary = 50000;

select * from employee_table
where salary != 50000;

select * from employee_table
where salary>50000;


select * from employee_table
where salary<50000;
 
-----LOGICAL OPERATORS---------

----OR OPERATOR---------------
select * from employee_table
where dept = 'HR' OR dept= 'IT';

---AND OPERATOR---------
select * from employee_table
where salary= '50000' AND dept= 'IT';

select * from employee_table 
where dept='IT' and salary<=50000;

----IN OPERATOR-----------
select * from employee_table
where dept in ('HR', 'Finance', 'IT');

----NOT IN OPERATOR----------
select * from employee_table
where dept not in ('Finance', 'IT');

---BETWEEN OPERATOR--------
select * from employee_table
where salary BETWEEN 50000 AND 60000;

------DISTINCT OPERATOR-----------

---(shows every dept)------
select dept from employee_table; 
 
 -----(show unique values and not duplicates)-------
select DISTINCT dept from employee_table; 

----ORDER BY---------------------------------
select * from employee_table ORDER BY fname;
select * from employee_table ORDER BY lname;
select * from employee_table ORDER BY dept;
select * from employee_table ORDER BY fname DESC; 
select * from employee_table ORDER BY emp_id DESC;
select * from employee_table ORDER BY hire_date DESC;

----LIMIT--------------------------------
select * from employee_table limit 3;
select emp_id from employee_table LIMIT 5;

------LIKE-----------------------------------
select * from employee_table WHERE fname LIKE 'A%';
select * from employee_table WHERE lname LIKE 'S%';
select * from employee_table WHERE fname LIKE '%a'

select * from employee_table WHERE fname like '%i%';

select * from employee_table where dept like '__';
select * from employee_table where fname like '____';
select * from employee_table where email like '__________@example.com';




