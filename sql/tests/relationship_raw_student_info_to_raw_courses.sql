-- Test: every enrolment belongs to a module run in raw_courses
-- Expected: 0 rows
SELECT
    si.code_module,
    si.code_presentation,
    si.id_student
FROM raw_student_info AS si
LEFT JOIN raw_courses AS c
    ON  si.code_module = c.code_module
    AND si.code_presentation = c.code_presentation
WHERE c.code_module IS NULL;
