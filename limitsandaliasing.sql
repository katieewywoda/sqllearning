#LIMIT

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3; #TOP 3 OLDEST PPL

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 1; #START AT POSITION 2, SELECT NEXT ROW

#ALIASING

SELECT gender, AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age>40; #"AS" is key, is not necessary (code will run as avg_age even without "AS")
