-- Test: one row per presentation of one course.
-- Passes when no rows are returned.
SELECT
    code_module,
    code_presentation,
    COUNT(*) AS row_count
FROM raw_courses
GROUP BY
    code_module,
    code_presentation
HAVING COUNT(*) > 1;
