-- Increase salary by 10% for all employees in the data science department

update employeess
set salary = salary * 0.10
where department = "data science";

set sql_safe_updates = 0;

-- Update department name from data analytics to da.
update employeess
set department = "da"
where department = "data analytics";

-- Delete all employees whose age is greater than 30.

delete from employeess
where age > 30;

-- Replace one employee’s department and city in a single query.
update employeess
set department = "sales",
city = "Bombay"
where emp_id = 4;



CREATE TABLE employe (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50)
);

INSERT INTO employe (emp_id, emp_name, age, department, salary, city) VALUES
(1, 'Amit', 24, 'IT', 30000, 'Mumbai'),
(2, 'Sneha', 28, 'HR', 35000, 'Pune'),
(3, 'Rahul', 26, 'Sales', 28000, 'Delhi'),
(4, 'Pooja', 32, 'IT', 45000, 'Mumbai'),
(5, 'Karan', 29, 'Finance', 40000, 'Pune'),
(6, 'Neha', 23, 'Sales', 25000, 'Nagpur'),
(7, 'Arjun', 31, 'HR', 38000, 'Delhi');

select * from employe;

-- Update salary by 5000 for employees working in IT and living in Mumbai.
update employe
set salary = salary + 5000
where department = "IT" and city = "Mumbai";

-- Delete all employees whose salary is less than 30000.
delete from employe where salary < 30000;

-- Insert records into projects only for employees that exist in the employees table.
INSERT INTO project (project_id, emp_id, project_name)
SELECT 9, emp_id, 'Dashboard Project'
FROM employeess
WHERE emp_id = 1;

-- Set department as 'General' wherever department is null
UPDATE employees
SET department = 'General'
WHERE department IS NULL;

-- Update joining date for all employees hired before a given date.
UPDATE employees
SET joining_date = '2026-01-01'
WHERE joining_date < '2025-01-01';

select * from project;
select * from employeess;

select emp_name as employees,joining_date as datee from employeess;
select * from employeess;
select emp_name as employees from employeess;
select emp_name,department from employeess;
select * from departmentss;

-- Display employee name, salary, and annual salary (salary * 12).
select emp_name,salary,salary * 12 as annual_salary from employeess;

-- Show a new column called bonus as salary * 0.10.
select emp_name,salary,salary * 0.10 as bonus from employeess;

-- Display all employees with alias names for each selected column.
SELECT 
    emp_name AS Employee_Name,
    salary AS Monthly_Salary,
    department AS Dept
FROM employees;

-- Write a query showing employee name, department, and a custom label 'Active Employee'.

SELECT 
    emp_name,
    department,
    'Active Employee' AS status
FROM employeess;

-- Display all records in a formatted manner using aliases.
SELECT 
    emp_id AS ID,
    emp_name AS Name,
    department AS Department,
    salary AS Salary,
    salary * 12 AS Annual_Salary
FROM employeess;

-- Show employees whose department is IT.
select * from employe where department = "IT";

-- Display employees whose city is Pune.
select * from employe where city = "Pune";

-- Find employees whose salary is greater than 30000.
select * from employe where salary > 30000;

-- Show employees whose age is less than 25.
select * from employe where age < 25;

-- Display employee with emp_id = 2.
select * from employe where emp_id = 2;

-- Show employees whose salary is between 25000 and 50000.
select * from employe where salary between 25000 and 50000;

-- Find employees whose age is between 22 and 30.
select * from employe where age between 22 and 30;

select * from employe;
-- Display employees who belong to HR or Sales.
select * from employe where  department = "Sales" OR department = "HR" ;

select * from employe where  department in("HR","Sales");

-- Show employees who are not from Mumbai.
select * from employe where city != "Mumbai";

-- Find employees whose department is not IT.
select * from employe where department <> "IT";

-- Show employees whose salary is greater than 30000 and city is Pune.
select * from employe where salary > 30000 and city = "Pune";

-- Find employees from Mumbai or Delhi with salary above 40000.
SELECT * 
FROM employe 
WHERE (city IN ('Mumbai','Delhi')) and salary > 40000 ;
  
SELECT * 
FROM employe 
WHERE (city = 'Mumbai' OR city = 'Delhi')
  AND salary > 40000;
  
-- Show employees whose age is not between 25 and 35.
select * from employe where age not between 25 and 35;

-- Find employees whose department is IT and age is less than 30.
select * from employe where department = "IT" and age < 30;

-- Write a query using multiple conditions with AND, OR, and NOT.
SELECT *
FROM employe
WHERE (department = 'IT' OR department = 'HR')
  AND salary > 30000
  AND NOT city = 'Delhi';

-- Show all distinct department names from employees.
select distinct emp_name as employees from employe;

-- Display unique city names.
select distinct city from employe;

-- Find distinct salary values.
select distinct salary from employe;

-- Show unique age values from the table.
select distinct age from employe;

-- Display distinct combinations of department and city.
select distinct city, department from employe;


-- Count how many unique departments are there.
select count(distinct department) from employe;

-- Show all different cities where employees work.
select distinct city from employe;

-- Display unique department and salary combinations.
select distinct department,salary from employe;

-- Find distinct city values in sorted order.
select distinct city  from employe order by city ;

-- Show unique employee ages greater than 25.
select distinct emp_name from employe where age > 25 ;

-- Find distinct departments where salary is above 30000.
select distinct department from employe where salary > 30000;

-- Display unique cities for employees in Sales.
select distinct city from employe where department = "Sales";

-- Show distinct department names excluding HR.
select distinct department from employe where department <> "HR";

-- Find unique combinations of city and department for employees under age 30.
select distinct city, department from employe where age < 30;

-- Write a query to return only non-repeating values for a given column.
select distinct emp_name from employe;

-- Display all employees sorted by salary in ascending order.
select * from employe order by salary;

-- Show employees sorted by age in descending order.
select * from employe order by age desc;

-- Sort employees by name alphabetically.
select * from employe order by emp_name;

-- Display employees sorted by city.
select * from employe order by city;

-- Sort department names in ascending order.
select * from employe order by department ;

-- Display employees sorted by department and then salary.
select * from employe order by department asc ,salary asc;

-- Sort employees by city ascending and age descending.
select * from employe order by city asc ,age desc;

-- Show employee names sorted by salary from highest to lowest.
select * from employe order by salary desc;

-- Sort records using column aliases.
SELECT 
    emp_name AS Name,
    salary AS Salary
FROM employe
ORDER BY salary DESC;

-- Display top-paid employees first.
select * from employe order by salary desc;

-- Sort employees by department and within each department by highest salary.
select * from employe order by department, salary desc;

-- Show employees in reverse alphabetical order.
select * from employe order by emp_name desc;

-- Write a query that sorts by multiple columns with mixed order.
SELECT *
FROM employees
ORDER BY city ASC, salary DESC, age ASC;

-- Display employees ordered by age, and if age is same, order by salary.
SELECT *
FROM employees
ORDER BY age ASC, salary ASC;

-- Show only first 3 records from employees.
select * from employe limit 3;

-- Display top 5 employees from the table.
select * from employe limit 5;

-- Retrieve only 2 department records.
select department from employe limit 2;

-- Show first 1 employee record.
select * from employe limit 1;

-- Display any 4 rows from the table.
select * from employe limit 4;

-- Show top 3 highest-paid employees.
select * from employe order by salary desc limit 3;

-- Display 2 youngest employees.
select * from employe order by age limit 2;

-- Show the first 5 employees after sorting by name.
select * from employe order by emp_name limit 5;

-- Retrieve 3 employees from Sales.
SELECT *
FROM employe
WHERE department = 'Sales'
LIMIT 3;

-- Show employees with highest salaries using ORDER BY and LIMIT.
select * from employe order by salary desc limit 5;

-- Show second highest salary using LIMIT.
select * from employe order by salary desc limit 1 offset 1;

-- Display 3rd to 5th employee records after sorting by age.
SELECT *
FROM employe
ORDER BY age ASC
LIMIT 3 OFFSET 2;

-- Show first 3 distinct department names.
SELECT DISTINCT department
FROM employe
LIMIT 3;

-- Write queries combining WHERE, ORDER BY, and LIMIT.
SELECT *
FROM employe
WHERE department = 'IT'
ORDER BY salary DESC
LIMIT 3;

SELECT emp_id, SUM(salary) AS total_amount
FROM employe
GROUP BY emp_id;

create table emploi(
    emp_id int,
    emp_name varchar(100),
    department varchar(100),
    city varchar(50),
    salary decimal(10,2),
    joining_date date
);

INSERT INTO emploi VALUES
(8, 'Pooja Shah', 'Finance', 'Mumbai', 72000, '2020-05-18'),
(9, 'Vikas Jain', 'IT', 'Pune', 80000, '2019-09-10'),
(10, 'Anjali Desai', 'Marketing', 'Ahmedabad', 52000, '2021-12-01'),
(11, 'Rohit Sharma', 'IT', 'Mumbai', 90000, '2018-04-22'),
(12, 'Kavya Nair', 'HR', 'Bangalore', 47000, '2022-02-14');

-- Aggregate Functions
-- Count total number of employees.
select count(emp_name) as total from emploi;

-- Find the total salary of all employees.
select sum(salary) as totalsal from emploi;

-- Calculate average salary of employees.
select avg(salary) as avgsal from emploi;

-- Find the minimum salary.
select min(salary) as avgsal from emploi;

-- Find the maximum salary.
select max(salary) as avgsal from emploi;

-- Simple GROUP BY
-- Count employees in each department.
select department,count(emp_name) as total from emploi group by department ;

-- Find total salary department-wise.
select department,sum(salary) as totalsal from emploi group by department ;

-- Calculate average salary per department.
select department,avg(salary) as total from emploi group by department ;

-- Find maximum salary in each department.
select department,max(salary) as total from emploi group by department ;

-- Find minimum salary in each department.
select department,min(salary) as total from emploi group by department ;


-- GROUP BY with Multiple Columns
-- Count employees based on department and city.
select department,city,count(*) as total from emploi group by department,city;

-- Find average salary for each city.
select city,avg(salary) as avgsal from emploi group by city;

-- Calculate total salary for each city and department.
select city, department, sum(salary) as total from emploi group by city, department;

-- Find maximum salary city-wise.
select city,max(salary) as maxsal from emploi group by city;

-- Count employees city-wise.
select city,count(*) as total from emploi group by city;

-- HAVING Clause

-- Show departments having more than 2 employees.
select department,count(*) as total from emploi group by department having count(*)  > 2;

-- Display departments where average salary is greater than 30000.
select department,avg(salary) as avgsal from emploi group by department having avg(salary) > 30000;

-- Find cities where total salary is more than 100000.
select city,sum(salary) as sal from emploi group by city having sum(salary) > 100000;

-- Show departments where maximum salary is above 50000.
select department,max(salary) as maxsal from emploi group by department having max(salary) > 50000;

-- Find departments with minimum salary less than 25000.
select department,min(salary) as minsal from emploi group by department having min(salary) > 25000;

-- Find department with highest average salary
select department,
avg(salary) as average_salary
from emploi group by department
order by average_salary desc
limit 1;

-- Show top 3 departments with highest total salary
select department, sum(salary) as total_salary
from emploi
group by department
order by total_salary desc
limit 3;

-- Find second highest salary using aggregate logic
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- Display employees whose salary is above average salary
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Show department-wise total employees, total salary, average salary
select department, count(*) as total_employees ,
sum(salary) as total_salary,
avg(salary) as avg_salary
from emploi group by department; 

-- Display city-wise max salary, min salary, average salary
select city,
max(salary) as maxsal,
min(salary) as minsal,
avg(salary) as avgsal
from emploi
group by city;

-- Show department and city with count, sum, avg salary
select department,city,
count(*) as total,
sum(salary) as sal,
avg(salary) as avgsal
from emploi
group by department,city;

-- Find department with lowest total salary
select department,
sum(salary) as sal
from emploi
group by department
order by sal
limit 1;

-- Show difference between max and min salary per department
select department,
max(salary) - min(salary) as difference
from emploi
group by department;

-- Find total salary of employees in IT
select sum(salary) as totalsalary from emploi
where department = "IT";

-- Count employees in Mumbai
select count(*) as total_employees from emploi
where city = "Mumbai";

-- Find average salary of employees who joined after 2022
select avg(salary) as avgsal from emploi where joining_date > '2022-12-31';

-- Show department-wise employee count where city is Pune
select department,city,count(*) as total_emp from emploi where city = "Pune"
group by department ; 

-- Display cities with more than 2 employees
select city,count(*) as total_emp from emploi
group by city
having count(*) > 2;

-- Find highest salary in each city
select city,max(salary) as total_sal from emploi
group by city;

-- Show departments with total salary greater than 50000
select department,sum(salary) as total_sal from emploi
group by department
having sum(salary) > 50000;

-- Find average salary excluding HR department
select avg(salary) as avgsal from emploi
where department <> "HR";

-- Count employees whose salary is above 30000
select count(*) as total_count from emploi
where salary > 30000;

-- Show department with highest number of employees
select department,count(*) as total_emp from emploi
group by department
order by count(*) desc
limit 1;