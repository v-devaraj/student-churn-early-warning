-- Test: every assessment result belongs to an enrolment in raw_student_info
-- Results have no course columns, so they are taken from raw_assessments
-- Expected: 0 rows
SELECT
    a.code_module,
    a.code_presentation,
    sa.id_student,
    sa.id_assessment
FROM raw_student_assessment AS sa
JOIN raw_assessments AS a
    ON sa.id_assessment = a.id_assessment
LEFT JOIN raw_student_info AS si
    ON  a.code_module = si.code_module
    AND a.code_presentation = si.code_presentation
    AND sa.id_student = si.id_student
WHERE si.id_student IS NULL;
