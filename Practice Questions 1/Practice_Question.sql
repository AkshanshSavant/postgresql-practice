------------------PRACTICE QUESTIONS---------------------
------------ALL TOPICS COVERED TILL NOW:----------
---------STRING FUNCTIONS, DISTINCT, LIMIT, ORDER BY, GROUP BY ETC----------
select * from employee_table;

-------TASK-1/Show data in this format 1:Raj:Sharma:IT-----------------
select CONCAT_WS(':', emp_id, fname, lname, dept) AS ID_Fullname_Dept from employee_table;

--------TASK-2/Show data in this format 1:Raj:Sharma:IT:50000-------------------
select CONCAT_WS(':', emp_id, fname, lname, dept, salary) AS ID_Fullname_Dept_Salary from employee_table;

------TASK-3/Show data in this format 1:Raj Sharma:IT:50000---------------------
select concat_ws(':', emp_id, CONCAT(fname, ' ', lname), dept, salary) from employee_table;

-----TASK-4/Show data in this format 4:Suman:FINANCE--------------Dept in UPPER CASE---------------
select CONCAT_WS(':', emp_id, fname, UPPER(dept)) from employee_table;

-----TASK-5/ Show data in this format----------------------
---I1 Raj------------
--H2 Priya----------- 
-------First letter of dept attached with emp_id then fname-----------------
select concat(left(dept,1), emp_id, ' ', fname) from employee_table;

---Find different types of departments in table----------
select distinct dept from employee_table;

----Display records with High to Low salary---------
select * from employee_table ORDER BY salary desc;
select emp_id, fname, salary from employee_table ORDER BY salary desc;

--------See only top 3 records from the table------
select * from employee_table limit 3;

----Show records where first name start with letter 'A'-------------
select * from employee_table WHERE fname LIKE 'A%';

---Show records where length of last name is 4-----------
select * from employee_table WHERE lname LIKE '____';
select * from employee_table WHERE LENGTH(lname)=4;

-----FInd total number of employees in database--------
select count(emp_id) from employee_table;

----Find number of employees in each dept----------
select dept, COUNT(emp_id) from employee_table group by dept;

-----find lowest salary paying------
select * from employee_table order by salary limit 1;
select * from employee_table
where
salary = (select min(salary) from employee_table);

----find highest salary paying----------
select * from employee_table order by salary desc limit 1;
select * from employee_table
where 
salary = (select max(salary) from employee_table );

---Find total salary paying in IT dept-----------
select dept, SUM(salary) from employee_table group by dept;

----Average salary paying in each dept----------
select dept, avg(salary) from employee_table group by dept;