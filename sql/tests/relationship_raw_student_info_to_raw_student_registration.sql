-- Test: every enrolment has a registration record
-- One-to-one link, so the opposite direction is tested in its own file
-- Expected: 0 rows
SELECT
    si.code_module,
    si.code_presentation,
    si.id_student
FROM raw_student_info AS si
LEFT JOIN raw_student_registration AS sr
    ON  si.code_module = sr.code_module
    AND si.code_presentation = sr.code_presentation
    AND si.id_student = sr.id_student
WHERE sr.id_student IS NULL;
