--------CASE EXPRESSION----------------
select * from employee_table;

-----Adding Salary Categories High and Low-----------------
select fname, lname, salary, 
CASE 
WHEN salary >= 50000 THEN 'High Salary'
ELSE 'Low Salary'
END AS salary_category
from employee_table;

----Adding More Salary Categories High, Medium and Low-----------
SELECT fname, salary, 
CASE
WHEN salary>= 55000 THEN 'High Salary'
WHEN salary BETWEEN 48000 AND 55000 THEN 'Mid Salary'
ELSE 'Low Salary'
END AS salary_category from employee_table; 


----TASK-1/ Give bonuses to the employees,----------
--bonus value should be 10% of salary-------------
select fname, salary,
CASE
WHEN salary>0 THEN ROUND(salary*0.10)
END AS Bonus from employee_table;

------TASK-2/ Write count of different categories of salaries------------
 ---FInd How many employees have High, medium and low salary?---------

 SELECT
 CASE
 WHEN salary>55000 THEN 'High Salary'
 WHEN salary BETWEEN 48000 AND 55000 THEN 'Mid Salary'
 ELSE 'Low Salary'
 END AS Salary_Category, COUNT(emp_id) as Employees_Having
 from employee_table 
 GROUP BY salary_category;
