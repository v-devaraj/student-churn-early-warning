-- Test: one row per assessment.
-- id_assessment is unique across all courses, so no course columns are needed.
-- Passes when no rows are returned.
SELECT
    id_assessment,
    COUNT(*) AS row_count
FROM raw_assessments
GROUP BY id_assessment
HAVING COUNT(*) > 1;
