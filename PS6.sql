create table employees
(employee_id int primary key,
employee_name varchar(20),
manager_id int,
department_name varchar(20),
salary int,
joining_date varchar(7)
);

create table performance
(employee_id int references employees(employee_id),
years int,
quarter int,
performance_score int);

create table payroll 
(employee_id int references employees(employee_id),
pay_period varchar(7),
net_pay int);

INSERT INTO employees VALUES
(1, 'Alice', NULL, 'HR', 90000, '2018-01'),      -- Top manager
(2, 'Bob', 1, 'HR', 60000, '2020-03'),
(3, 'Charlie', 1, 'HR', 65000, '2021-06'),
(4, 'David', NULL, 'IT', 120000, '2017-09'),    -- Top manager
(5, 'Eve', 4, 'IT', 80000, '2019-11'),
(6, 'Frank', 4, 'IT', 75000, '2022-02'),
(7, 'Grace', 5, 'IT', 70000, '2023-05'),
(8, 'Hannah', NULL, 'Finance', 110000, '2016-07'), -- Top manager
(9, 'Ian', 8, 'Finance', 72000, '2021-04');

INSERT INTO performance VALUES
(2, 2024, 1, 88),
(2, 2024, 2, 92),
(2, 2024, 3, 95),
(2, 2024, 4, 97),
(3, 2024, 1, 78),
(3, 2024, 2, 80),
(3, 2024, 3, 82),
(3, 2024, 4, 85),
(5, 2024, 1, 91),
(5, 2024, 2, 94),
(5, 2024, 3, 96),
(5, 2024, 4, 98),
(6, 2024, 1, 85),
(6, 2024, 2, 87),
(6, 2024, 3, 89),
(6, 2024, 4, 90),
(7, 2024, 2, 99),   -- qualifies for temp table (>95)
(9, 2024, 3, 97);   -- qualifies for temp table (>95)

INSERT INTO payroll VALUES
(2, '2024-01', 5000),
(2, '2024-02', 5000),
(2, '2024-03', 5000),
(3, '2024-01', 5400),
(3, '2024-02', 5400),
(5, '2024-01', 6700),
(5, '2024-02', 6700),
(5, '2024-03', 6700),
(6, '2024-01', 6200),
(6, '2024-02', 6200),
(7, '2024-02', 5800),
(9, '2024-03', 6000);

/** 1. SQL Views
Create a view named EmployeeSummary that combines Employees and Performance tables to display:
EmployeeName
Department
ManagerID
Average PerformanceScore for the current year
Objective: Simplify reporting for employee performance metrics.**/

create view employee_summary as(
select e.employee_name,e.department_name,e.manager_id,avg(p.performance_score)over()
from employees e
join performance p 
on e.employee_id=p.employee_id
where p.years=extract(year from current_date)
);

/**2. Materialized Views
Create a materialized view named DepartmentPayrollSummary to precompute:
Total monthly salary for each department.
Average salary for employees in each department.
Objective: Optimize payroll reporting and analysis.**/

create materialized view department_payroll_summary as(
select e.department_name,avg(e.salary)
from employees e
group by e.department_name
);
select * from department_payroll_summary;

/**3. Recursive SQL Queries
Write a recursive query to generate a hierarchical structure of employees under a given manager.
Example Output:
Manager → Direct Reports → Indirect Reports (nested hierarchy).
Objective: Analyze team structures and reporting relationships.**/

with recursive hierarchy as (
select e.employee_id,e.employee_name,e.manager_id from employees e
where e.employee_id=1
UNION ALL
select e.employee_id,e.employee_name,e.manager_id from employees e
join hierarchy h 
on e.manager_id=h.employee_id
) select * from hierarchy;

/**4. User-Defined Functions
Create a user-defined function named CalculateBonus to compute an employee’s bonus based on:
PerformanceScore and Salary.
Formula: Bonus = Salary * 0.1 if PerformanceScore > 90, else Salary * 0.05.
Use this function to display bonuses for all employees.
Objective: Modularize bonus calculation logic for reuse.**/



/**5. Temporary Tables
Create a temporary table to store employees eligible for a special incentive:
Criteria: Employees with a PerformanceScore > 95 in any quarter.
Update the Payroll table to reflect a 10% salary increase for these employees using the temporary table.
Objective: Perform intermediate operations on selected data without affecting the main database.**/
