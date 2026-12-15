-----------///Stored Routine --> Stored Procedure and User Defined Functions///----------

SELECT * FROM employee_table
ORDER BY emp_id; 

UPDATE employee_table 
SET salary = 95000
WHERE emp_id = 1; 

-----------//Creating STORED PROCEDURE//------------
CREATE OR REPLACE PROCEDURE update_salary
(
set_emp_id INT,
new_salary INT
)
LANGUAGE plpgsql
AS $$
BEGIN 
UPDATE employee_table
SET salary = new_salary
WHERE emp_id = set_emp_id;
END;
$$;

-----------//Calling a STORED PROCEDURE//------------
CALL update_salary(3, 91000); 

-----------//DROPING a STORED PROCEDURE//-----------
DROP PROCEDURE update_salary(int, int);

------Task-1 Creating STORED PROCEDURE for adding a employee and its details------
CREATE OR REPLACE PROCEDURE add_emp_details
(
new_emp_id INT, 
new_fname VARCHAR(150),
new_lname VARCHAR(150),
new_email VARCHAR(200),
new_dept VARCHAR(50),
new_salary INT,
new_hire_date DATE
)
LANGUAGE plpgsql 
AS $$
BEGIN 
INSERT INTO employee_table 
VALUES
(new_emp_id, 
new_fname, 
new_lname, 
new_email, 
new_dept, 
new_salary, 
new_hire_date);
END;
$$;

------Calling add_emp_details STORED PROCEDURE-------
CALL add_emp_details(11, 'Akshansh', 'Savant', 'akshanshsavant@email.com', 'Tech', 99000, '2027-01-01');

SELECT * FROM employee_table
ORDER BY emp_id;

-------//Task-1 Find the name of employees in each department-----------
-----Having Maximum salary//------------------

-----------First Way- Sub-Query-------------
SELECT 
e.emp_id, 
e.fname,
e.lname,
e.dept,
e.salary
FROM employee_table e
WHERE e.dept = 'HR'	
AND
e.salary = 
(
SELECT(MAX(emp.salary))
FROM 
employee_table emp
WHERE
emp.dept = 'HR'
);

--------By USER DEFINED FUNCTION--------------
CREATE OR REPLACE FUNCTION max_dept_wise_salary(dept_name VARCHAR)
RETURNS TABLE(emp_id INT, fname VARCHAR, lname VARCHAR, dept VARCHAR, salary INT)
AS $$
BEGIN 
RETURN QUERY
SELECT
e.emp_id, e.fname, e.lname, e.dept, e.salary 
FROM employee_table e
WHERE 
e.dept = dept_name
AND
e.salary = 
(
SELECT MAX(emp.salary)
FROM employee_table emp
WHERE 
emp.dept = dept_name
);
END;
$$
LANGUAGE plpgsql

--------Calling a USER DEFINED FUNCTION------------
SELECT * FROM max_dept_wise_salary('Tech');


----------//WINDOW FUNCTION//----------------

--------OVER() CLAUSE-----------
-------Advanced Analytics-------------

------RUNNING TOTAL---------
SELECT fname, lname, dept, salary, 
SUM(salary) OVER(ORDER BY salary)
FROM 
employee_table; 

--------Running/Moving AVERAGE---------
SELECT fname, lname, dept, salary,
AVG(salary) OVER(ORDER BY salary) 
FROM 
employee_table;

---------ROW_NUMBER(), PARTITION BY-------------
-----//Task-2 Group all the employees by their dept, with------
----their fname, lname, dept, salary//------------
SELECT
ROW_NUMBER()
OVER(PARTITION BY dept), 
fname, lname, dept, salary
FROM 
employee_table;

--------RANK() & DENSE_RANK() Functions-----------
-----//Task-3 Give rank to all employees based on their salary-------
---(highest salary will get RANK-1 and lowest will get lowest rank)------
SELECT
RANK() OVER(ORDER BY salary DESC),
fname, dept, salary
FROM
employee_table;

------Making two salaries equal for understanding DENSE_RANK()-------
UPDATE employee_table
SET salary = 99000
WHERE emp_id = 2; 
SELECT * FROM employee_table ORDER BY salary DESC;

---Now Two salaries got Rank-1 and no one got Rank-2------
---so for more accuracy we will use DENSE_RANK()------
SELECT 
DENSE_RANK() OVER(ORDER BY salary DESC),
fname, lname, dept, salary
FROM 
employee_table;

------Understanding LAG() & LEAD()--------
SELECT salary, 
LAG(salary) OVER(ORDER BY salary)
FROM employee_table; 

SELECT salary,
LEAD(salary) OVER(ORDER BY salary DESC)
FROM employee_table;