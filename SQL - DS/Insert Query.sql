USE queries_and_operations;

-- Total employee count
SELECT COUNT(*) AS Total_Employees FROM New_Employees;

-- Check employee IDs
SELECT MIN(employee_id) AS Start, MAX(employee_id) AS End
FROM New_Employees;

-- Display all employees
SELECT * FROM New_Employees
ORDER BY employee_id DESC;

# # SQL INSERT INTO Statement
INSERT INTO employees
VALUES
    (116,'Balkrushna Naik','IT','Pune',50000,24,1,'2002-08-02',4.8,205);

# Inserting Data into Specific Columns
INSERT INTO Employees(employee_id,department,city)
VALUES (117,'Sales','Ahilyanagar');

# Inserting Data from One Table into Another Table

# 1.  Insert All Columns from Another Table

INSERT INTO employees
SELECT * FROM new_employees;

SELECT * FROM employees;

# 2. Insert Specific Columns from Another Table

# INSERT INTO employees (employee_id,employee_name,department)
# SELECT employee_id,new_employees.employee_name, new_employees.department FROM new_employees;


