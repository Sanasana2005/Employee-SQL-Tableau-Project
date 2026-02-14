create database employee_db;
use employee_db;
create table employees(
emp_id int primary key ,
emp_name varchar(50) ,
department varchar(30) ,
salary int ,
joining_date date
);
insert into employees values
(1,'Amit','IT',60000,'2021-06-15'),
(2,'Neha','HR',45000,'2022-02-10'),
(3,'Ravi','Finance',55000,'2020-09-01'),
(4,'Priya','IT',70000,'2019-11-20'),
(5,'Karan','HR',40000,'2023-01-05'),
(6,'Sneha','Finance',65000,'2021-08-12'),
(7,'Rahul','IT',62000,'2022-07-18'),
(8,'Anita','Finance',58000,'2020-03-25');
select * from employees;
select emp_name , salary from employees where department="IT";
select * from employees where salary>55000;
select * from employees where joining_date>"2021-01-01";
select department,avg(salary) as avg_salary from employees group by department;
select department,count(emp_id) as total_employees from employees group by department;
select max(salary) as max_salary from employees;
select emp_name,salary from employees order by salary desc limit 1;
use employee_db;
select * from employees e where salary > (select avg(salary) from employees where department=e.department);
select max(salary) as max_salary from employees where salary<(select max(salary) from employees); 
select department,avg(salary) as avg_salary from employees group by department order by avg_salary desc limit 1;
select department,sum(salary) as total_salary from employees group by department;