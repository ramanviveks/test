CREATE DATABASE ps4;
use ps4;
create table employee_management
(emp_id int primary key,
name varchar(50),
dept_id int,
salary decimal(10,2),
age int,
join_date date);

create table departments
(dept_id int primary key,
dept_name varchar(50),
location varchar(50));

create table emp_archive
(emp_id int primary key,
name varchar(50),
dept_id int,
salary decimal(10,2),
join_date date,
exit_date date);

insert into employee_management values
(101, 'Amit Sharma', 1, 85000, 45, '2019-04-12'),
(102, 'Priya Nair', 2, 92000, 34, '2021-06-15'),
(103, 'Rohit Verma', 1, 110000, 28, '2023-01-20'),
(104, 'Sneha Reddy', 3, 45000, 61, '2015-02-10'),
(105, 'Karan Gupta', 4, 67000, 39, '2020-11-01'),
(106, 'Divya Pillai', 1, 78000, 29, '2018-09-15'),
(107, 'Manoj Kumar', 5, 52000, 59, '2017-03-22'),
(108, 'Lakshmi Rao', 3, 120000, 41, '2016-12-05'),
(109, 'Sahil Singh', 6, 38000, 25, '2022-08-14'),
(110, 'Meera Joseph', NULL, 90000, 32, '2019-05-09');

insert into departments values
(1, 'IT', 'New York'),
(2, 'HR', 'Chicago'),
(3, 'Finance', 'New York'),
(4, 'Marketing', 'Los Angeles'),
(5, 'Sales', 'Houston'),
(6, 'Operations', 'Boston');

insert into emp_archive values
(101, 'Amit Sharma', 1, 85000, '2019-04-12', '2023-12-30'),
(104, 'Sneha Reddy', 3, 45000, '2015-02-10', '2024-01-15'),
(109, 'Sahil Singh', 6, 38000, '2022-08-14', '2024-03-10'),
(120, 'Old Employee', 5, 70000, '2005-01-01', '2020-01-01');

-- 1. Update, Delete, and Truncate
-- Update: Increase the salary of all employees in the "IT" department by 10%.
update emp_archive 
set salary=salary+(salary*0.10) 
where dept_id = 
(select dept_id from departments where dept_name='IT');

-- Delete: Remove employees from the database who are older than 60 years.
delete from employee_management 
where age>60;

-- Truncate: Clear the Employee_Archive table.
truncate emp_archive;

-- 2. SQL Joins
-- Write queries to:
-- Perform an INNER JOIN to list all employees with their department names.
select e.emp_id,e.name,d.dept_name from employee_management e
join departments d on e.dept_id=d.dept_id;

-- Use a LEFT JOIN to list all departments, including those without any employees.
select d.dept_id,d.dept_name,count(e.emp_id)
from departments d left join 
employee_management e on d.dept_id=e.dept_id
group by d.dept_id,d.dept_name;

-- Use a RIGHT JOIN to list all employees, including those who may not have a department assigned.
select e.emp_id,e.name,d.dept_id from departments d 
right join employee_management e on d.dept_id=e.dept_id;

-- Use a FULL JOIN to list all departments and employees, even if they don’t match.
select e.emp_id,e.name,d.dept_name 
from employee_management e 
outer join departments d on 
e.dept_id=d.dept_id;

-- Perform a SELF JOIN to find employees who share the same department.
select e1.name,e2.name,e1.dept_id
from employee_management e1 
join employee_management e2 
on e1.dept_id= e2.dept_id
order by e1.dept_id;

-- Use a CROSS JOIN to generate all possible pairs of employees and departments.
select e.emp_id,e.name,d.dept_id,d.dept_name
from employee_management e 
cross join departments d;

-- Use a NATURAL JOIN to automatically match employees to departments (based on column names).
select * from employee_management natural join departments;

-- 3. Union and Union All

-- Combine two queries:
-- List employees working in "New York" (in Departments table) using UNION.
-- List employees who joined before 2020 using UNION ALL.
(select e.emp_id,e.name from employee_management e 
join departments d on e.dept_id=d.dept_id 
where d.location='New York')
UNION
(select e.emp_id,e.name from employee_management e
where YEAR(join_date)<2020);

-- 4. Except Operator

-- Find all employees who are in the Employees table but not in the Employee_Archive.
select e.emp_id,e.name from employee_management e 
where e.emp_id not in(select e1.emp_id from emp_archive e1);

-- 5. Intersect Operator

-- Find employees who are present in both the Employees table and the Employee_Archive.
(select e.emp_id,e.name from emp_management e) 
INTERSECT
(select e1.emp_id,e1.emp_name from employee_archive e1);
-- 6. Merge
-- Write a query to merge new salary updates into the Employees table using the following dataset:
/*CREATE TABLE SalaryUpdates (
EmpID INT,
NewSalary DECIMAL(10, 2)
);*/

-- Update employee salaries where EmpID matches and insert new rows for employees not already in the Employees table.

-- 7. CASE Statement
-- Write a query to categorize employees based on their salary:
-- High Salary for salaries > 100,000
-- Medium Salary for salaries between 50,000 and 100,000
-- Low Salary for salaries < 50,000

select emp_id,name, 
case when(salary>10000) then 'High Salary'
when (salary>50000) then 'Medium Salary'
else 'Low Salary' end as salary_tier,salary
from employee_management;