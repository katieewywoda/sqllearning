#STORED PROCEDURES

SELECT *
FROM employee_salary
WHERE salary >= 50000;


CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >= 50000;

CALL large_salaries()

DELIMITER $$
CREATE PROCEDURE large_salaries_3()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >=50000;
	SELECT * 
	FROM employee_salary
	WHERE salary>=10000;
END $$
DELIMITER ;

CALL large_salaries_3();

DELIMITER $$
CREATE PROCEDURE large_salaries_4(parameter_muffin INT)
BEGIN
	SELECT salary
	FROM employee_salary
    WHERE employee_id = parameter_muffin;
END $$
DELIMITER ;

CALL large_salaries_4(1)