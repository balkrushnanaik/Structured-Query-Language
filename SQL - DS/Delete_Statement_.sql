# SQL DELETE Statement

SELECT * FROM new_employees;

# Example 2: Deleting Multiple Records

DELETE FROM new_employees
WHERE department = 'IT';


# Rolling Back DELETE Operations
BEGIN;

DELETE FROM new_employees;

ROLLBACK;