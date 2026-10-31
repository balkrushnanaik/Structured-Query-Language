# SQL UPDATE Statement

SELECT * FROM employees;

# Example 1: Update Single Column
UPDATE employees
SET salary = 100000
WHERE employee_id = 101;

# Example 2: Updating Multiple Columns

UPDATE employees
SET department = 'Sales',
    salary = 50000
WHERE employee_id = 102;

# Example 3: Omitting WHERE Clause in UPDATE Statement

UPDATE employees
SET employee_name = 'Balkrushna Naik';