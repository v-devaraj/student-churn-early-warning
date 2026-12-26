-- Test: every click record belongs to an enrolment in raw_student_info
-- Expected: 0 rows
SELECT
    sv.code_module,
    sv.code_presentation,
    sv.id_student,
    sv.id_site
FROM raw_student_vle AS sv
LEFT JOIN raw_student_info AS si
    ON  sv.code_module = si.code_module
    AND sv.code_presentation = si.code_presentation
    AND sv.id_student = si.id_student
WHERE si.id_student IS NULL;
