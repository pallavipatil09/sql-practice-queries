create table employeess(
emp_id int,
emp_name varchar(100),
age int,
department varchar(100),
salary decimal,
city varchar(100)
);

alter table employeess add constraint pk_empid primary key (emp_id);

insert into employeess values(1,"pallavi",21,"data analytics",40000,"karjat"),
(2,"sanika",22,"developer",20000,"Alibag"),
(3,"sakshi",21,"data science",30000,"khopoli"),
(4,"anajli",25,"java",25000,"rasayani"),
(5,"tanvi",26,"data science",35000,"rasayani");


insert into employeess(emp_id,emp_name) values(6,"mitali");
create table departmentss(
dept_id int,
dept_name varchar(100),
location varchar(100)
);
select * from departmentss;

insert into departmentss values (101,"data science","rasayani"),
(102,"developer","Alibag"),
(103,"data analytics","karjat");

alter table departmentss add constraint pk_dept primary key(dept_id);

alter table employeess
add column joining_date date;


create table project(
project_id int primary key,
project_name varchar(100),
emp_id int,
foreign key (emp_id) references employeess(emp_id));

insert into project values (1,"prent",1),(2,"eye detection",2),(3,"amazon sales analysis",3);
insert into project values (4,"netflix recommendation",4);
select * from project;

create table emp(
emp_id int not null,
salary decimal(10,2) check (salary > 10000),
department varchar(100) default "general");
select * from employeess;

insert into emp(emp_id,salary) values (1,100011);

insert into employeess values(7,"sanem",32,"data entry",20000,"istambul","2022-09-22");

insert into employeess values(8,"can",35,"software engineer",100000,"turkey","2026-08-23"),
(9,"laila",37,"finance",34000,"istambul","2024-07-01");

update employeess
set salary = 90000
where emp_id = 1;

update employeess
set city = "Mankhurd"
where emp_id = 3;

delete from employeess where emp_id = 5;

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