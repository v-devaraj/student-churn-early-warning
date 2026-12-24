-- Test: one result per student per assessment.
-- Passes when no rows are returned.
SELECT
    id_assessment,
    id_student,
    COUNT(*) AS row_count
FROM raw_student_assessment
GROUP BY
    id_assessment,
    id_student
HAVING COUNT(*) > 1;
