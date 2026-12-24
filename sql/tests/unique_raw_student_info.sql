-- Test: one row per student in one presentation of one course (an enrolment).
-- id_student alone is not enough: a student can have several enrolments.
-- Passes when no rows are returned.
SELECT
    code_module,
    code_presentation,
    id_student,
    COUNT(*) AS row_count
FROM raw_student_info
GROUP BY
    code_module,
    code_presentation,
    id_student
HAVING COUNT(*) > 1;
