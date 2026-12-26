-- Test: every registration record has an enrolment in raw_student_info
-- One-to-one link, so the opposite direction is tested in its own file
-- Expected: 0 rows
SELECT
    sr.code_module,
    sr.code_presentation,
    sr.id_student
FROM raw_student_registration AS sr
LEFT JOIN raw_student_info AS si
    ON  sr.code_module = si.code_module
    AND sr.code_presentation = si.code_presentation
    AND sr.id_student = si.id_student
WHERE si.id_student IS NULL;
