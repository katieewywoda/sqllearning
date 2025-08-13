SELECT * 
FROM employee_salary
WHERE first_name = 'Leslie';
#"=", ">", "<" are COMPARISON OPERATORS


SELECT * 
FROM employee_salary
WHERE salary > 50000;

SELECT *
FROM employee_demographics 
WHERE gender != "Female";

SELECT *
FROM employee_demographics 
WHERE birth_date > "1985-01-01";

#AND OR NOT -- Logical Operators

SELECT *
FROM employee_demographics 
WHERE birth_date > "1985-01-01"
AND gender = "male";

SELECT *
FROM employee_demographics 
WHERE birth_date > "1985-01-01"
OR NOT gender = "male";

SELECT *
FROM employee_demographics 
WHERE (first_name = "Leslie" AND age = 44) 
OR age > 55;

#LIKE STATEMENT
# % MEANS ANYTHING
# _ MEANS SOMETHING SPECIFIC
SELECT *
FROM employee_demographics
WHERE first_name LIKE "%er%"; #ANYTHING COMES BEFORE, ANYTHING COMES AFTER

SELECT *
FROM employee_demographics 
WHERE first_name LIKE 'a___';#GIVES A SPECIFIC NUMBER OF SPACES TO FILL

SELECT *
FROM employee_demographics 
WHERE birth_date LIKE '%1989%'