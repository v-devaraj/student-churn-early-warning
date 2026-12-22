# Metrics Register

Every number used in the README, reports or dashboard is listed here, with its
definition and the file that produces it.

**Labels:** MEASURED = counted directly from the data. ESTIMATED = depends on an
assumption. ASSUMED = an input that is not in the data. PLANNED = to be measured
in a future pilot. SYNTHETIC = from simulated data.

**Unit:** one enrolment, meaning one student in one run of one module. A student
who takes two modules counts as two enrolments.

| Metric | Definition | Formula | Value | Label | Produced by | Date |
|---|---|---|---|---|---|---|
| Overall withdrawal rate (Finance definition) | Share of all registrations that were withdrawn at any time, including before the module started | All withdrawals ÷ all registrations | 30.90% (10,072 of 32,593) | MEASURED | `sql/00_churn_reconciliation.sql` | 22 Dec 2026 |
| In-course churn rate | Share of enrolments active at the module start that were later withdrawn | Withdrawals after day 0 ÷ enrolments not withdrawn on or before day 0 | 23.65% (6,975 of 29,496) | MEASURED | `sql/00_churn_reconciliation.sql` | 22 Dec 2026 |

## Notes

- **Why the two rates differ:** 3,097 enrolments were withdrawn on or before day 0.
  The Finance definition includes them; the in-course rate leaves them out of both
  the numerator and the denominator.
- **Status:** first count, based on withdrawal dates. To be checked against the
  recorded final results during data understanding.
- **Day 0 rule:** withdrawals on day 0 are treated as pre-start. Counting them as
  in-course would give 24.72%, so the choice does not change the message.
- **Late joiners:** students who registered after the module started are included in
  the in-course rate, in both the numerator and the denominator, because they took
  the module and could withdraw from it.
- **Variation:** the in-course rate differs widely between module runs. The overall
  figure should not be read as typical of any single module.
