create database company_rewards_portal;
use company_rewards_portal;
create table employee_rewards
(employee_id int primary key,
employee_name varchar(100),
dept varchar(50),
reward_type varchar(50),
reward_points int,
reward_date date);

insert into employee_rewards 
(employee_id,employee_name,dept,reward_type,reward_points,reward_date) values
(101, 'Amit Sharma', 'Sales', 'Badge', 120, '2024-12-11'),
(102, '  Priya Nair', ' HR', 'Coin', 300, '2025-01-05'),
(103, 'rohit Verma', 'IT', 'Badge', 180, '2025-01-20'),
(104, 'Sneha Reddy', 'Finance', 'Star', 450, '2025-02-11'),
(105, 'KARAN GUPTA', 'Marketing', 'Coin', 250, '2025-02-18'),
(106, 'divya pillai', 'IT', 'Badge', 90, '2025-02-22'),
(107, 'Manoj Kumar', ' Sales', 'Star', 600, '2025-03-02'),
(108, 'Lakshmi Rao', 'Finance', 'Coin', 320, '2025-03-10'),
(109, 'Sahil Singh', 'Operations', 'Badge', 140, '2025-03-15'),
(110, 'Meera Joseph', 'HR', 'Star', 500, '2025-03-20'),
(111, 'Rahul Dev', ' IT', 'Coin', 210, '2025-01-17'),
(112, 'Anjali Menon', 'Sales', 'Badge', 330, '2025-02-25'),
(113, '  Vivek Anand', 'Marketing', 'Star', 700, '2025-03-05'),
(114, 'Pooja K', 'Finance', 'Coin', 260, '2025-03-22'),
(115, 'George Mathew', 'Operations', 'Star', 480, '2025-02-14'),
(116, 'Tanya S', 'HR', 'Badge', 150, '2025-01-29'),
(117, '  Rishi Kumar', 'IT', 'Coin', 520, '2025-03-01'),
(118, 'Alok Singh', 'Marketing', 'Badge', 110, '2025-02-08'),
(119, 'Harini S', 'Operations', 'Coin', 350, '2025-03-12'),
(120, 'Nisha Thomas', 'Finance', 'Star', 650, '2025-03-30');

-- Aggregate Functions:
-- Write a query to calculate the total reward points, the highest reward points, and the 
-- average reward points earned by all employees.
select sum(reward_points) as total_reward_points,
max(reward_points) as highest_reward_points,
avg(reward_points) as avg_reward_points 
from employee_rewards;

-- String Functions:
-- Write a query to:
-- Convert all EmployeeName values to uppercase.
select upper(employee_name) from employee_rewards;

-- Remove any leading spaces from Department values.
select rtrim(dept) from employee_rewards;

-- Concatenate the EmployeeName with their Department (format: Name - Department).
select concat(employee_name,'-',dept) from employee_rewards;

-- Order By and Limit:
-- Write a query to fetch the top 5 employees with the highest reward points, 
-- sorted in descending order.
select employee_id,employee_name,reward_points from employee_rewards
order by reward_points desc limit 5;

-- Group By Clause:
-- Write a query to group the total reward points by department and display the department name 
-- along with the total points.
select dept,sum(reward_points) from employee_rewards 
group by dept;

-- Having Clause:
-- Modify the query from the previous task to only display departments that have earned more 
-- than 1000 total reward points.
select dept,sum(reward_points) as total_reward_points from employee_rewards 
group by dept having total_reward_points>1000;
