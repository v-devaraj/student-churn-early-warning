-- Test: one row per learning resource.
-- id_site is unique across all courses, so no course columns are needed.
-- Passes when no rows are returned.
SELECT
    id_site,
    COUNT(*) AS row_count
FROM raw_vle
GROUP BY id_site
HAVING COUNT(*) > 1;
