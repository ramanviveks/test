use ps5;
-- Challenge Questions
-- 1. Use Subqueries
-- Find the employees earning above the average salary in their respective departments.
select e.name,e.salary,e.dept_id 
from employees e
where e.salary
>(select avg(e1.salary) from employees e1
where e1.dept_id=e.dept_id);

-- 2. Use a WITH Clause (CTE)
-- Using a Common Table Expression, calculate the average performance score for each department, 
-- then list employees with performance scores above their department’s average.

with temp_cte as
(select avg(p.performance_score) from performance p 
join employees e on p.employee_id=e.employee_id
group by e.dept_id)
select * from temp_cte;

-- 3. Basic Window Functions
-- For all employees, assign:
-- RANK based on their salary within their department.
select rank()over(partition by dept_id order by salary desc) as rank_by_sal,
name,dept_id,salary from employees;


-- ROW_NUMBER to each employee in the company based on their hire date (earliest first).
select row_number()over(partition by dept_id order by hire_date) as row_no,
name,hire_date from employees;

-- 4. Advanced Window Functions
-- Determine the employee who received the highest performance score 
-- (FIRST_VALUE) in each department.
-- Identify the employee with the lowest performance score (LAST_VALUE) in each department.
-- For each employee, calculate their position as a percentile (CUME_DIST) within their 
-- department based on salary.

select e.employee_id,e.name,e.dept_id,p.performance_score,
first_value(p.performance_score)over(partition by e.dept_id order by p.performance_score desc
rows between unbounded preceding and current row) as test,
last_value(p.performance_score)over(partition by e.dept_id order by p.performance_score desc
rows between current row and unbounded following) as test1,
cume_dist()over(partition by e.dept_id order by p.performance_score
rows between unbounded preceding and current row) as test3
from employees e
join performance p on e.employee_id=p.employee_id;

-- 5. Aggregate Functions as Window Functions
-- For each department, compute:
-- The average salary and display it alongside each employee's salary.
select distinct dept_id,sum(salary)over(partition by dept_id) from employees;

-- The sum of performance scores and list it alongside each individual’s score.
select e.name,p.performance_score,sum(p.performance_score)over() from employees e
join performance p on e.employee_id=p.employee_id;