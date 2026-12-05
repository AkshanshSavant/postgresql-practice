select * from employee_table;

--------GROUP BY----------
select dept from employee_table GROUP BY dept;

select dept, COUNT(emp_id) from employee_table GROUP BY dept;

select dept, SUM(salary) from employee_table GROUP BY dept;

select dept, MAX(salary) from employee_table GROUP BY dept;

select dept, MAX(fname) from employee_table GROUP BY dept;

