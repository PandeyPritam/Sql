create  database Pratice;
use Pratice;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50),
    budget INT
);

INSERT INTO departments VALUES
(10, 'HR', 'Delhi', 80000),
(20, 'Finance', 'Mumbai', 120000),
(30, 'IT', 'Bangalore', 200000),
(40, 'Sales', 'Delhi', 95000),
(50, 'Marketing', 'Chennai', 150000);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    job_title VARCHAR(50),
    salary INT,
    manager_id INT,
    department_id INT,
    join_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO employees VALUES
(101, 'John', 'Manager', 75000, NULL, 10, '2020-01-10'),
(102, 'Smith', 'Analyst', 45000, 101, 10, '2020-03-15'),
(103, 'Allen', 'Clerk', 30000, 101, 10, '2021-02-20'),

(201, 'David', 'Manager', 90000, NULL, 20, '2019-07-05'),
(202, 'Mary', 'Analyst', 55000, 201, 20, '2020-05-10'),
(203, 'James', 'Clerk', 32000, 201, 20, '2021-06-18'),

(301, 'Robert', 'Manager', 110000, NULL, 30, '2018-11-11'),
(302, 'Sophia', 'Developer', 60000, 301, 30, '2019-04-25'),
(303, 'Emma', 'Developer', 58000, 301, 30, '2020-08-30'),
(304, 'Liam', 'Clerk', 35000, 301, 30, '2021-12-01'),

(401, 'Olivia', 'Manager', 70000, NULL, 40, '2019-01-15'),
(402, 'Noah', 'Salesman', 40000, 401, 40, '2020-09-20'),
(403, 'Mia', 'Salesman', 42000, 401, 40, '2021-03-12'),

(501, 'William', 'Manager', 95000, NULL, 50, '2020-02-05'),
(502, 'Ava', 'Executive', 50000, 501, 50, '2020-06-22'),
(503, 'Ethan', 'Executive', 52000, 501, 50, '2021-07-29');

CREATE TABLE countries (
    country_id INT PRIMARY KEY,
    country_name VARCHAR(50)
);

INSERT INTO countries VALUES
(1, 'India'),
(2, 'USA'),
(3, 'UK'),
(4, 'Germany'),
(5, 'Brazil');

CREATE TABLE covid_cases (
    country_id INT,
    report_date DATE,
    confirmed INT,
    deaths INT,
    recovered INT,
    FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

INSERT INTO covid_cases VALUES
(1, '2020-05-02', 50000, 1500, 25000),
(2, '2020-05-02', 60000, 2000, 30000),
(3, '2020-05-02', 20000, 500, 12000),
(4, '2020-05-02', 15000, 300, 8000),
(5, '2020-05-02', 30000, 1000, 15000),

(1, '2020-05-03', 52000, 1600, 27000),
(2, '2020-05-03', 63000, 2200, 35000),
(3, '2020-05-03', 21000, 550, 13000),
(4, '2020-05-03', 17000, 350, 10000),
(5, '2020-05-03', 32000, 1100, 18000);

-- Find the employee(s) earning more than the average salary.
select name,salary from employees
where salary > (select AVG(salary) from employees);

-- Get the employee(s) with the highest salary.
select name,salary from employees
where salary =(select max(salary) from employees);

-- Get the employee(s) with the lowest salary.
select name, salary from employees
where salary = (select min(salary) from employees);

-- Find the second highest salary using a subquery.
SELECT name, salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (SELECT MAX(salary) FROM employees)
);
-- Display the names of employees who work in the department where ‘John’ works.
SELECT name FROM employees
WHERE department_id = (
    SELECT department_id
    FROM employees
    WHERE name = 'John'
);
-- Find the department name where employee with ID = 101 works.
SELECT department_name
FROM departments
WHERE department_id = (
    SELECT department_id
    FROM employees
    WHERE emp_id = 101
);

-- Find the employee(s) who joined after the earliest joining date.
SELECT name, join_date
FROM employees
WHERE join_date > (
    SELECT MIN(join_date)
    FROM employees
);

-- List all departments whose budget is greater than the average budget.
select department_name,budget from departments
where budget > (select avg(budget) from departments);

-- Display the employee(s) with salary equal to the average salary.
SELECT name, salary
FROM employees
WHERE salary=(SELECT AVG(salary) FROM employees);

-- Show the employee(s) who joined before the latest joining date.
SELECT name, join_date
FROM employees
WHERE join_date < (
    SELECT MAX(join_date)
    FROM employees
);
-- Display employees working in departments located in ‘Delhi’.
select location,department_name from departments 
where location ="Delhi";

SELECT e.name, e.emp_id, d.department_name, d.location
FROM employees e
JOIN departments d 
    ON e.department_id = d.department_id
WHERE d.location = 'Delhi';

-- List employees earning more than at least one employee in department 20 (ANY).
select name,salary,department_id from employees
where salary > any(select salary from employees 
where department_id = 20
);
-- List employees earning more than all employees in department 30 (ALL).
SELECT name, salary, department_id
FROM employees
WHERE salary > All (
    SELECT salary
    FROM employees
    WHERE department_id = 30
);
-- Find all employees whose department is among those that have a budget > 1,00,000.
SELECT name, department_id
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE budget > 100000
);
-- Find all employees whose manager_id is in the list of managers who handle more than 5 employees.
SELECT name, department_id, manager_id
FROM employees 
WHERE manager_id IN (
    SELECT manager_id
    FROM employees
    WHERE manager_id IS NOT NULL
    GROUP BY manager_id
    HAVING COUNT(*) > 5
);
-- Show employees whose salary matches any employee from department 50.
SELECT name, department_id, salary
FROM employees
WHERE salary = ANY (
    SELECT salary
    FROM employees
    WHERE department_id = 50
);
-- Find employees working in a department that has fewer than 5 employees.
SELECT name, department_id
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING COUNT(*) < 5
);
-- Display employees who work in the same job title as ‘Smith’.
SELECT name, job_title, department_id
FROM employees
WHERE job_title = (
    SELECT job_title
    FROM employees
    WHERE name = 'Smith'
);
-- List employees who earn the maximum salary in their department.
SELECT e.name, e.department_id, e.salary, e.join_date
FROM employees e
WHERE e.salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE department_id = e.department_id
);
-- Show department(s) where at least one employee earns above 50,000.
SELECT department_id, department_name
FROM departments
WHERE department_id IN (
    SELECT DISTINCT department_id
    FROM employees
    WHERE salary > 50000
);




