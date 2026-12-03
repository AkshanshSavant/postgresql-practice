insert into employee_table(fname, lname, email, dept, salary, hire_date)
values
('Anjali', 'Mehta', 'Anjali.mehta@example.com', 'Finance', 61000, '2018-12-03'),
('Vijay', 'Nair', 'Vijay.nair@example.com', 'Marketing', 50000, '2020-04-19');

update employee_table
set emp_id = 7
where emp_id = 8;

select * from employee_table;