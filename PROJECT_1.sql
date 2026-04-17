show databases;
create database analysis;
use analysis;
create table departments(department_id int primary key, department_name varchar(20), manager_name varchar(20));
insert into departments(department_id,department_name,manager_name)values
(1,"sales","amit"),(2,"it","neha"),(3,"hr","rohit"),(4,"finance","anjali");
desc departments;
select * from departments;


create table employees(emp_id int primary key,emp_name varchar(20),department_id int, salary bigint(12), experience int, rating int);
insert into employees (emp_id,emp_name,department_id,salary,experience,rating) value
(101,"rahul",1,50000,3,4),
(102,"priya",2,70000,5,5),
(103,"aman",1,45000,2,3),
(104,"sneha",3,40000,4,4),
(105,"vikas",4,65000,6,5),
(106,"ritu",2,72000,7,5),
(107,"karan",3,38000,2,3),
(108,"meena",1,52000,4,4),
(109,"arjun",4,60000,5,4),
(110,"pooja",2,75000,6,5);
select * from employees;

-- SHOW ALL EMPLYEES.
select * from employees;

-- SHOW ALL EMPLOYEE WHOSE SALARY IS GREATER THAN 60000.
select * from employees where salary> 60000;

-- SHOW EMPLOYEES SORTED BY SALARY(HIGHEST SALARY).
select * from employees order by salary desc;

-- SHOW EMPLOYEES WITH EXPERIENCE MORE THAN 4 YEARS.
select * from employees where experience>4;

-- FIND THE AVERAGE SALARY OF EMPLOYEE.
select avg(salary) as avg_salary from employees;

-- FIND THE HIGHEST SALARY IN THE COMPANY.
select max(salary) as max_salary from employees;

-- SHOW EMPLOYEES WHO WORK IN THE IT DEPARTMENT.
select e.emp_name,d.department_name from employees as e inner join departments as d on e.department_id=d.department_id where d.department_name="it";

-- DISPLAY EMPLOYEE NAME AND DEPARTMENT NAME USING JOIN.
select e.emp_name,d.department_name from employees as e join departments as d on e.department_id=d.department_id;

-- WHICH EMPLOYEE HAS THE HIGHEST SALARY.
select emp_name, salary from employees where salary=(select max(salary) from employees);

-- SHOW ALL EMPLOYEES WHO WORK IN IT DEPARTMENT.
select emp_name,department_name from employees as e join departments as d on e.department_id=d.department_id where department_name="it";

-- WHICH DEPARTMENT HAS THE MAXIMUM EMPLOYEES.
select department_name,count(emp_name) as total_emp from 
departments as d join employees as e on d.department_id=e.department_id group by department_name;

-- FIND TOTAL EMPLOYEES IN EACH DEPARTMENT.
select department_name,count(*) as total_emp from departments as d join employees as e on d.department_id=e.department_id group by department_name;

-- FIND THE AVERAGE SALARY DEPARTMENT WISE.
select department_name, avg(salary) as avg_salary from departments as d join employees as e on d.department_id=e.department_id group by department_name;

-- FIND THE TOTAL EXPENCSE PER DEPARTMENT.
select department_name, sum(salary) as total_expense from departments as d join employees as e on
d.department_id=e.department_id group by department_name; 

-- CATEGORIZE EMPLOYEES BASED ON RATING USING CASE STATEMENT(EXCELLENT, GOOD, AVERAGE, POOR).
select emp_name,rating,
case
when rating>= 5 then "excellent"
when rating=4 then "good"
when rating=3 then "average"
else "poor"
end as performance from employees;

-- WHICH DEPARTMENT HAS THE HIGHEST AVERAGE SALARY.
select d.department_name,avg(e.salary) as avg_salary from departments as d
join employees as e on d.department_id=e.department_id group by d.department_name
order by avg_salary desc limit 1;

-- WHICH DEPARTMENT HAS THE MAXIMUM EMPLOYEES.
select department_name,count(*) as total_employees from departments
group by department_name order by total_employees desc limit 1;







