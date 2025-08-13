SELECT *
FROM employee_demographics;

SELECT * 
FROM employee_salary;

#INNER JOIN

SELECT dem.employee_id, age, occupation
FROM employee_demographics AS dem
INNER JOIN employee_salary As sal
	ON dem.employee_id = sal.employee_id;
    
#OUTER JOINS (LEFT JOIN (takes everything from left table and matches with right)
#and RIGHT JOIN (takes everything from right table and matches it to left))
SELECT *
FROM employee_demographics AS dem
RIGHT JOIN employee_salary As sal
	ON dem.employee_id = sal.employee_id;
    
#SELF JOIN (tie the table to itself)
SELECT emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa,
emp1.last_name as last_name_santa,
emp2.employee_id as emp_emp,
emp2.first_name as first_name_emp,
emp2.last_name as last_name_emp
FROM employee_salary as emp1
JOIN employee_salary as emp2
	ON emp1.employee_id + 1 = emp2.employee_id;
    
# JOINING MULTIPLE TABLES
SELECT *
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
INNER JOIN parks_departments AS pd
	ON sal.dept_id = pd.department_id;
    
SELECT * 
FROM parks_departments
