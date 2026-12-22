-- Purpose : Compare Finance's withdrawal rate with the in-course churn rate.
-- Input   : raw_student_registration (one row per student per module run;
--           every column stored as text, missing values written as '?')
-- Output  : one row with the counts and rate for each definition
--
-- Definitions
--   Finance rate   : all withdrawals / all registrations
--   In-course churn: withdrawals after day 0 / students enrolled at start
--   Day 0 is the module start. Withdrawals on or before day 0 are pre-start
--   and are left out of both parts of the in-course rate.

WITH registrations AS (
    -- '?' must become NULL before the cast, otherwise the cast fails
    SELECT
        CAST(NULLIF(date_unregistration, '?') AS INTEGER) AS withdrawal_day
    FROM raw_student_registration
),

finance AS (
    SELECT
        COUNT(*) AS registrations,
        SUM(CASE WHEN withdrawal_day IS NOT NULL THEN 1 ELSE 0 END) AS withdrawals
    FROM registrations
),

in_course AS (
    -- NULL means the student never withdrew, so they must be kept
    SELECT
        COUNT(*) AS enrolled_at_start,
        SUM(CASE WHEN withdrawal_day > 0 THEN 1 ELSE 0 END) AS withdrawals
    FROM registrations
    WHERE withdrawal_day IS NULL
       OR withdrawal_day > 0
)

SELECT
    finance.registrations AS all_registrations,
    finance.withdrawals AS all_withdrawals,
    ROUND(100.0 * finance.withdrawals / finance.registrations, 2) AS finance_rate_pct,
    in_course.enrolled_at_start,
    in_course.withdrawals AS in_course_withdrawals,
    ROUND(100.0 * in_course.withdrawals / in_course.enrolled_at_start, 2) AS in_course_churn_pct
FROM finance
CROSS JOIN in_course;
