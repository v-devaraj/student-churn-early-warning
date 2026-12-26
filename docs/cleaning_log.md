# Cleaning Log

Every data issue found, the rule chosen and the reason. Raw tables are never changed;
the rules are applied when the cleaned (staging) tables are built.
Percentages are shares of all 32,593 enrolments unless stated otherwise.

| # | Column | Issue | Rows affected | Decision |
|---|---|---|---|---|
| 1 | student_info.imd_band | Missing, stored as a placeholder | 1,111 (3.41%) | Flag; exclude from the deprivation test only |
| 2 | student_registration.date_registration | Missing, stored as `?` | 45 (0.14%) | Flag; exclude from the registration-timing test only |

## 1. Missing deprivation band (26 Dec 2026)

- **Pattern:** not random. North Region (731 of 1,823, 40.1%) and Ireland (266 of 1,184, 22.5%)
  hold 90% of the missing values. The cause is unknown.
- **Rule:** convert to NULL and add a flag column. Values are not filled in.
- **Reason:** no other table holds the band. Using a region's most common band would invent
  values and could distort the result.
- **Effect:**
  - Churn rate: none; the column is not used.
  - Deprivation test (H8): rows without a band are left out of the comparison, and their withdrawal
    rate is reported as a separate group. North Region is under-represented.
  - Risk score: none; deprivation is not used by default.

## 2. Missing registration date (26 Dec 2026)

- **Rule:** convert to NULL and add a flag column. Values are not filled in.
- **Reason:** the date is not recorded in any other table.
- **Effect:**
  - Churn rate: none; the column is not used.
  - Registration-timing test (H3): rows are left out.
  - Risk score: students are still scored, with no points from the registration rule.
