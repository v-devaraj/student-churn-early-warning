-- Test: every learning resource belongs to a module run in raw_courses
-- Expected: 0 rows
SELECT
    v.code_module,
    v.code_presentation,
    v.id_site
FROM raw_vle AS v
LEFT JOIN raw_courses AS c
    ON  v.code_module = c.code_module
    AND v.code_presentation = c.code_presentation
WHERE c.code_module IS NULL;
