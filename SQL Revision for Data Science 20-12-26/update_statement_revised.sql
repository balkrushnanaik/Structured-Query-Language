USE revision_of_sql;

CREATE TABLE IF NOT EXISTS students(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(10) CHECK (gender IN('Male', 'Female') ),
    email VARCHAR(255) UNIQUE,
    mobile_number VARCHAR(10),
    department VARCHAR(20) CHECK (department IN('CS','CE','ME','IT','AI','E&TC')),
    admission_date DATE,
    city VARCHAR(255),
    state VARCHAR(255),
    percentage DECIMAL(5,2),
    fees DECIMAL(10,2),
    is_active BOOLEAN DEFAULT TRUE
);

DROP TABLE students;

SELECT COUNT(*) AS 'Total_Students' FROM students;
SELECT * FROM students
ORDER BY percentage DESC
LIMIT 5;

-- Update Statement :
-- Update the city of the student whose email is dhruv.saini.0001@students.example.com from Kota to Jaipur.
UPDATE students
SET city = 'Jaipur'
WHERE email = 'dhruv.saini.0001@students.example.com';

SELECT * FROM students
WHERE email = 'dhruv.saini.0001@students.example.com';

-- Set is_active to FALSE for all currently active students who took admission before 1 January 2024.

UPDATE students
SET is_active = FALSE
WHERE admission_date < 2024-01-01;

SELECT COUNT(*) FROM students
WHERE is_active = FALSE;

/*
Increase the percentage by 2 percentage points for students who satisfy both conditions.
- Department is CS.
- Percentage is greater than or equal to 60 and less than 70.
For example, 65.50 should become 67.50.
*/

UPDATE students
SET percentage = percentage + 2
WHERE department = 'CS' AND percentage >= 60 AND percentage <70;

SELECT * FROM students
WHERE percentage = 67.50;

-- Increase the fees by 5% for all students belonging to the IT department who took admission during 2025. Expected affected rows: 35
UPDATE students
SET fees = fees + (fees * 5 / 100)
WHERE department = 'IT' AND admission_date = 2025;

SELECT COUNT(*) FROM students
WHERE department = 'IT' AND admission_date = 2025;

/*
 The college has decided to provide scholarships to AI department students who took admission on or after 1 January 2025.

Update their fees according to the following criteria.
Percentage	Scholarship
90 and above	20% discount
80 to below 90	10% discount
Below 80	No change
Condition: Use a single UPDATE statement with CASE WHEN.

Expected affected rows: 21
 */

UPDATE students
SET fees =
    CASE
        WHEN percentage >= 90 THEN fees - (fees * 20 / 100)
        WHEN percentage BETWEEN 80 AND 90 THEN fees - (fees * 10 / 100)
        ELSE fees
    END
WHERE department = 'AI' AND students.admission_date >= '2025-01-01';



/*

CASE WHEN with UPDATE

 UPDATE table_name
SET column_name =
    CASE
        WHEN condition1 THEN new_value1
        WHEN condition2 THEN new_value2
        ELSE column_name
    END
WHERE condition;
 */
