select * from employee_table;

-------STRING FUNCTIONS-----------------

---------CONCAT------------
select CONCAT('Hello', 'World');

select CONCAT(fname, lname) from employee_table;

select emp_id, CONCAT(fname, lname) AS Full_Name from employee_table; 

select emp_id, CONCAT(fname,'_', dept) AS Name_Dept from employee_table;

--------CONCAT_WS------------
select CONCAT_WS('-', fname, lname) AS fullname from employee_table;

select CONCAT_WS('/', fname, dept, salary) AS name_dept_salary from employee_table;

-------SUBSTR/SUBSTRING------------
select SUBSTR('Hello World!', 1, 2); 

select substring('Hello Buddy!', 1, 5);

-----REPLACE-----------------------------
select REPLACE('Hello World', 'World', 'Buddy');

select REPLACE(dept, 'IT', 'Tech') AS dept from employee_table;

--------REVERSE---------------------
select REVERSE('Hello World');

select REVERSE(fname) AS Reverse_Fname from employee_table;

--------------LENGTH------------------
select LENGTH('Akshansh Savant');

select emp_id, LENGTH(fname) AS lenght_of_emp_name from employee_table;

----------select all employees whose length of name 
-------is less than or equal to 4------------------
select * from employee_table where length(fname)<=4; 



---------UPPER & LOWER--------------
select UPPER('akshansh');
select LOWER('AKSHANSH');

select UPPER(fname)from employee_table;
select LOWER(lname) from employee_table;

-----LEFT & RIGHT---------------------
select LEFT('HELLO WORLD', 4); 
select RIGHT('HELLO WORLD', 5);

---------TRIM----------------
select length('   HELL   ');
select length(TRIM('   HELL   '));

---POSITION-----------------
select POSITION('sh' in 'Akshansh');
select POSITION('nsh' in 'Akshansh');