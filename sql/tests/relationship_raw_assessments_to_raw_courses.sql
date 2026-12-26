-- Test: every assessment belongs to a module run in raw_courses
-- Expected: 0 rows
SELECT
    a.code_module,
    a.code_presentation,
    a.id_assessment
FROM raw_assessments AS a
LEFT JOIN raw_courses AS c
    ON  a.code_module = c.code_module
    AND a.code_presentation = c.code_presentation
WHERE c.code_module IS NULL;
