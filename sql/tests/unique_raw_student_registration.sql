-- Test: one registration record per student in one presentation of one course.
-- Same key as raw_student_info.
-- Passes when no rows are returned.
SELECT
    code_module,
    code_presentation,
    id_student,
    COUNT(*) AS row_count
FROM raw_student_registration
GROUP BY
    code_module,
    code_presentation,
    id_student
HAVING COUNT(*) > 1;
