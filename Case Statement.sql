-- CASE Statement

SELECT first_name,
last_name, 
age,
CASE 
    WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 31 and 50 THEN 'Middle-aged people'
    WHEN age BETWEEN 51 AND 59 THEN 'Older adults'
    WHEN age >= 60 THEN 'Senior Citizen'
END AS Age_Bracket
FROM Parks_and_Recreation.employee_demographics;

-- Pay Increase and Bonus
-- < 50000 = 5%
-- > 50000 = 7%
-- Finance = 10% Bonus

SELECT first_name, last_name, salary,
CASE
    WHEN salary < 50000 THEN salary + (salary * 0.05) -- salary * 1.05
    WHEN salary > 50000 THEN salary + (salary * 0.07) -- salary * 1.07
END AS Incremented_Salary,
CASE
    WHEN dept_id = 6 THEN salary * 0.10
END AS Bonus
FROM Parks_and_Recreation.employee_salary;