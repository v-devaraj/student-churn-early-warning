-- Test: every assessment result belongs to an assessment in raw_assessments
-- Expected: 0 rows
SELECT
    sa.id_assessment,
    sa.id_student
FROM raw_student_assessment AS sa
LEFT JOIN raw_assessments AS a
    ON sa.id_assessment = a.id_assessment
WHERE a.id_assessment IS NULL;
