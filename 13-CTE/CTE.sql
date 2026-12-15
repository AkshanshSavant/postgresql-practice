-----------//CTE (Common Table Expression)//-----------------
------Here I practiced about CTE and TRIGGERS using Bank Database created by me------
----consisting of emp_id, fname, lname, designation, dept, salary------

-------Creating Bank Table-------------------
CREATE TABLE bank
(
emp_id SERIAL PRIMARY KEY, 
fname VARCHAR(150) NOT NULL,
lname VARCHAR(150) NOT NULL,
designation VARCHAR(50),
dept VARCHAR(50),
salary INT NOT NULL
);

------Inserting Values into Bank Table------------
INSERT INTO bank(fname, lname, designation, dept, salary)
VALUES
('Raju', 'Rastogi', 'Manager', 'Loan', 37000),
('Sham', 'Mohan', 'Cashier', 'Cash', 32000),
('Baburao', 'Apte', 'Associate', 'Loan', 25000),
('Paul', 'Philip', 'Accountant', 'Account', 45000),
('Alex', 'Watt', 'Associate', 'Deposit', 35000),
('Rick', 'Watt', 'Manager', 'Account', 65000),
('Leena', 'Jhonson', 'Lead', 'Cash', 25000),
('John', 'Paul', 'Manager', 'IT', 75000),
('Alex', 'Watt', 'Probation', 'Loan', 40000);

-----Reading Bank Table-----------------
SELECT * FROM bank ORDER BY emp_id; 

-----------USECASE-1 We want to calculate the average salary per department and-------
----then find all employees whose salary is above the average salary of their department------

---------By Using CTE------------
WITH avg_salary AS
(
SELECT dept, AVG(salary) AS Average_Salary FROM bank GROUP BY dept
)

SELECT 
b.emp_id, b.fname, b.lname, b.dept, b.salary, a.Average_Salary
FROM bank b
JOIN 
avg_salary a
ON 
b.dept = a.dept
WHERE
b.salary > a.Average_Salary; 


------USECASE-2 We want to find the highest-paid employee----
---in each department------------------
WITH max_salary AS
(
SELECT dept, MAX(salary) AS Maximum_Salary FROM bank GROUP BY dept
)

SELECT 
b.fname AS Maximum_Salaried_Employee , b.lname, b.dept, b.salary
FROM bank b
JOIN 
max_salary m
ON
b.dept = m.dept
WHERE 
b.salary = m.Maximum_Salary;

----------------//TRIGGERS//---------------------------
----USECASE- Check salary and if updated salary is negative return 0-------
----Using TRIGGER------------------
CREATE OR REPLACE FUNCTION check_salary()
RETURNS TRIGGER AS $$
BEGIN 
IF NEW.salary < 0
THEN 
NEW.salary = 0;
END IF;
RETURN NEW;
END;
$$ LANGUAGE plpgsql; 

CREATE TRIGGER before_update_salary
BEFORE UPDATE ON bank 
FOR EACH ROW
EXECUTE FUNCTION check_salary();

-----Checking TRIGGER---------
UPDATE bank 
SET salary = -55000
WHERE emp_id = 105;

SELECT * FROM bank ORDER BY emp_id;