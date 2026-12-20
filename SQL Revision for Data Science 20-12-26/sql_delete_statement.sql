-- SQL DELETE Statement — Practice Test

/*
 Delete the student whose email address is radhika.londhe.0002@students.example.com.
Expected deleted rows: 1
 */

DELETE
FROM students
WHERE email = 'radhika.londhe.0002@students.example.com';

/*
 Delete all students who took admission before 1 January 2022.
Expected deleted rows: 108
 */

DELETE
FROM students
WHERE admission_date < '2022-01-01';

/*
 Delete all students who satisfy the following conditions.
- Department is IT.
- Percentage is below 60%.
- Admission date is on or after 1 January 2024.
Expected deleted rows: 13
 */

DELETE
FROM students
WHERE department = 'IT'
  AND percentage < 60
  AND admission_date >= '2024-01-01';

/*
 Delete all students who satisfy the following conditions.
- Belong to either the CE or ME department.
- Live in Maharashtra.
- Took admission during 2023.
Expected deleted rows: 20
 */

DELETE
FROM students
WHERE department = 'CE'
   OR department = 'ME'
    AND state = 'Maharashtra'
    AND YEAR(admission_date) = 2023;

/*
 Delete the 5 lowest-scoring students who satisfy the following conditions.
- Department is E&TC.
- Admission date is on or after 1 January 2025.
- Students must be selected according to their lowest percentages.
Hint: Use ORDER BY and LIMIT.
 */

 SELECT * FROM students
 WHERE department = 'E&TC'
 ORDER BY percentage
 LIMIT 5;

DELETE FROM students
WHERE department = 'E&TC' AND admission_date >= '2025-01-01'
ORDER BY percentage
LIMIT 5;


