-- Test: every click record points to a learning resource in raw_vle
-- id_site is unique in raw_vle, so it is enough for the join
-- Expected: 0 rows
SELECT
    sv.code_module,
    sv.code_presentation,
    sv.id_student,
    sv.id_site
FROM raw_student_vle AS sv
LEFT JOIN raw_vle AS v
    ON sv.id_site = v.id_site
WHERE v.id_site IS NULL;
