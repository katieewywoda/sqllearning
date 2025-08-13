#CASE STATEMENTS
SELECT first_name,
last_name,
CASE
	WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 31 and 50 THEN 'Old'
    WHEN age >= 50 THEN 'Oldest'
END as age_bracket
FROM employee_demographics;

#PAY INCREASE / BONUS

# <50000 = 5% raise
# >50000 = 7% raise
#Finance = 10% raise

SELECT first_name, last_name, salary,
CASE 
	WHEN salary < 50000 THEN salary * 1.05
    WHEN salary > 50000 THEN salary * 1.07
END as new_salary,
CASE
	WHEN dept_id = 6 THEN salary * 0.1
END as bonus
FROM employee_salary;