# Problem Statement

> Business scenario is hypothetical; analysis uses the public OULAD dataset.

## Background

LearnSphere, an online-learning provider, loses a large share of students before they
finish their modules. A Finance report put overall withdrawals at about 3 in 10
registrations; this figure includes people who cancelled before their course started,
so this project uses a narrower, in-course definition (see *Churn definition*).

Withdrawal matters on three levels:

- **Students** lose time, fees and progress towards a qualification.
- **The business** loses fee revenue, and lower completion rates weaken its reputation
  and future enrolments.
- **Tutors** usually learn a student is struggling only after they have gone quiet or
  withdrawn, which is too late to help.

Today there is no systematic way to identify, early in a module, which students are
likely to withdraw, so tutor outreach is reactive rather than targeted.

## Stakeholders (by function)

| Function | What they need from this work | Main concern |
|---|---|---|
| Student Success (sponsor) | Evidence of who withdraws, when and why; a working early-warning approach; a churn number leadership can trust | Showing impact quickly; consistency with figures already reported |
| Tutor Operations | A short, ranked weekly list of at-risk students, sized to tutor capacity, with a suggested action for each | Workload: lists too long to act on; reduced capacity in assessment-deadline weeks |
| Product (learning platform) | Risk signals that could later trigger in-app nudges | In-app features being deprioritised (parked for a later phase) |
| Analytics | A rigorous, reproducible method with no data leakage and clearly labelled claims | Over-claiming impact; inconsistent metric definitions |
| Finance | A churn figure reconciled with their existing reporting | Conflicting numbers circulating to leadership |

## Decision this work will inform

**Operational (weekly).** Tutor Operations decides which students tutors proactively contact
each week, and in what order. From week 4 of each module, this work provides a ranked list of
at-risk students, refreshed weekly and capped at available tutor capacity
(~100 calls per week across all modules, ASSUMED; ~50 in assessment-deadline weeks).

**Strategic (one-off).** The Student Success team and leadership decide whether to adopt this
early-warning approach and run a controlled pilot to measure its real effect on withdrawals.
Decisions on tutor capacity follow the pilot, not this analysis: historical data can show how
well the risk score identifies future withdrawers (measured), but not whether contacting them
prevents withdrawal (estimated here, tested in the pilot).

## Churn definition (to be confirmed against the data in Phase 2)

**Unit:** one student in one run of one module (a student-module-run).

| Element | Definition |
|---|---|
| Population ("enrolled at start") | Student-module-runs not withdrawn on or before day 0. Depends only on the withdrawal date, so students who registered after the start are included |
| Churn event | A formal withdrawal recorded after the module start (withdrawal day > 0) |
| Window | From day 1 to the end of the module run |
| Churn rate | In-course withdrawals ÷ student-module-runs enrolled at module start |

**Special cases**

- **Withdrew on or before day 0 (pre-start withdrawal):** excluded from the churn rate and the
  risk-score population; counted and reported separately, as a likely admissions or onboarding
  issue rather than a learning one.
- **Stayed enrolled but failed:** not churn under this definition. Sized separately in the
  diagnosis as possible "silent dropouts".

**Difference from Finance's figure:** Finance counts all withdrawals, including pre-start
withdrawals, out of all registrations. Removing pre-start withdrawals from both the numerator and
denominator means the in-course churn rate will be lower than Finance's figure.

**Risk-score population:** student-module-runs enrolled at module start and still enrolled on
day 28. All of them are scored; only the highest-ranked, up to tutor capacity, are flagged
for contact.

## Scope

**In scope**

| Area | Deliverable |
|---|---|
| Diagnosis | Withdrawal rate, timing of withdrawals, rates by module and student background, and behaviour of withdrawers compared with completers before withdrawal; each hypothesis tested with evidence |
| Risk score | Point-based rules using only data available by day 28; risk tiers; back-test (precision, capture rate, lift, lead time), designed on 2013 module runs and validated unchanged on 2014 runs |
| Segments and actions | Risk × engagement segments, an action playbook per segment, and a weekly ranked contact list capped at tutor capacity |
| Impact and measurement | Scenario-based estimate of withdrawals prevented (estimated) and a randomised pilot design to measure the real effect (planned) |
| Communication | Interactive dashboard, one-page recommendations memo, and a reproducible public code repository |

**Out of scope**

| Item | Reason |
|---|---|
| Machine-learning models | A rule-based score is transparent, easy for tutors to understand and quick to maintain |
| Running the pilot or measuring the real effect of tutor calls | The historical data contains no tutor contact, and a pilot needs real calls to live students; it is designed here and run by the business |
| In-app nudges | Parked by the business for a later phase, after this project |
| Production deployment (live pipelines, cloud, scheduling, web apps) | This is an analysis and design project on historical data; the weekly list is demonstrated by replaying past module runs |

**Data scope**

- **Dataset:** Open University Learning Analytics Dataset (OULAD), public and anonymised; module
  runs from 2013 and 2014, with final outcomes and withdrawal dates known for both years.
- **Design and validation:** rules are designed on 2013 runs and validated unchanged on 2014 runs,
  for modules present in both years (to be confirmed in Phase 2).
- **Use of 2014 data:** descriptive figures for the business (overall withdrawal rate, timing,
  rates by module and year) use all runs. Behaviour comparisons that shape the rules use 2013
  runs only; 2014 is held out from anything rule-related until validation, so the validation
  result reflects performance on unseen data.
- **Populations:**

| Population | Definition | Used for |
|---|---|---|
| All registrations | Every student-module-run | Reconciliation with Finance; pre-start withdrawals reported separately |
| Enrolled at start | Not withdrawn on or before day 0 (includes late joiners) | Churn rate and diagnosis |
| Risk-score population | Enrolled at start and still enrolled on day 28 | Scoring and back-test |
| Flagged | Highest-ranked students, up to tutor capacity | Weekly contact list |

## Success metrics

Success is judged at three levels, set before any results are seen. Targets are proposed by
Analytics, for the sponsor to confirm.

**1. Score quality (measured in the Phase 5 back-test; targets judged on 2014 validation runs)**

| Metric | Definition | Target |
|---|---|---|
| Baseline rate | Share of the risk-score population who later withdraw | Reference point (no target) |
| Precision | Share of flagged students who later withdraw | Reported with lift |
| **Lift** | Precision ÷ baseline rate | **≥ 2×** |
| Capture rate | Share of all later withdrawers who were flagged | Reported; limited by tutor capacity |
| **Lead time** | Median days between being flagged and withdrawing, for correctly flagged students | **≥ 14 days** |
| Stability | Lift on 2014 validation runs compared with 2013 design runs | Lift stays ≥ 2× on 2014 |

Target rationale: 2× means the list is clearly better than random selection without demanding
perfection from simple rules; 14 days gives tutors at least two weeks to act.

**2. Operational usefulness (shown in Phase 6 by replaying past module runs)**

- Weekly list from week 4, ranked by risk score
- List size within capacity: ≤ 100 students per week across all modules (≤ 50 in
  assessment-deadline weeks)
- Each listed student shown with the main reasons for their score and a suggested action

**3. Business outcome (planned; measurable only in a pilot run by the business)**

- Primary metric: in-course withdrawal rate of flagged students who are contacted, compared with
  a randomly assigned uncontacted control group
- Design (sample size, significance test, guardrail metrics) in the measurement plan (Phase 7)

## Constraints

| Type | Constraint | Effect on the work |
|---|---|---|
| Operations | Tutor capacity of about 100 proactive calls per week across all modules, about 50 in assessment-deadline weeks, 15–20 minutes per first call (ASSUMED, stakeholder-stated) | The weekly list is capped at capacity, so precision matters more than capture |
| Operations | The list must be ready at the start of each week, from week 4 | Signals must be simple to compute and refresh weekly |
| Data: timing | Scoring may use only data available by day 28; diagnosis may use only data from before each student's withdrawal | As-of logic in every query; no information from the future |
| Data: content | No record of past tutor contact; days are relative to module start (no calendar dates); limited background fields; some missing or placeholder values (e.g. deprivation band, undated assessments) | Impact cannot be measured from history; missing values handled and logged, never silently dropped |
| Data: coverage | Historical runs from 2013 and 2014 only; not all modules ran in both years | Validation limited to modules present in both years |
| Data: licence | OULAD is published under CC BY 4.0 | Attribution required in the repository and dashboard |
| Method | Rules, SQL, descriptive statistics and simple statistical tests only; no machine learning | Every rule must be explainable to a tutor in one sentence |
| Tools | Free, local tools (DuckDB, Python, Tableau Public); no cloud or production systems | Everything must re-run on a single laptop; anything published on Tableau Public is public |
| Time | One analyst, about 4 weeks (~120–150 hours); first churn figures due to the sponsor early in the project | Phases have hour budgets; optional work is cut first if time runs short |

## Hypotheses

Written before any data was explored; each is tested in the diagnosis (Phase 4), using 2013 runs
for behaviour comparisons. A hypothesis may turn out false or work in the opposite direction;
that is reported as a finding, not hidden.

- **Signal:** available by day 28; candidate for the risk score.
- **Context:** student background; used to explain who withdraws. Whether it enters the risk
  score is a separate fairness decision, made and justified in Phase 5.

| # | Students who… are more likely to withdraw | Because… | Data | Type |
|---|---|---|---|---|
| H1 | …have low learning-material activity in days 1–28 (bottom quarter of their module run) | They fall behind early, and the gap widens as the content builds | studentVle | Signal |
| H2 | …have no learning-material activity before the module starts | No preparation or study time set aside, a sign of weak commitment or planning | studentVle (day < 0) | Signal |
| H3 | …registered close to the start date (e.g. within the last 7 days) | The decision was rushed and study time was not planned | studentRegistration | Signal |
| H4 | …did not submit, or submitted late, the first assessment | The first visible sign of falling behind; missed work piles up | studentAssessment, assessments | Signal* |
| H5 | …scored below the pass mark (40) on the first assessment | Early difficulty with the content leads to discouragement | studentAssessment | Signal* |
| H6 | …are repeating the module (one or more previous attempts) | The difficulty that stopped them before is likely to return (direction tested both ways: experience may help) | studentInfo | Signal |
| H7 | …are studying a heavy credit load (several modules at once) | Time is split across competing modules and deadlines | studentInfo | Signal |
| H8 | …live in the most deprived areas (IMD band 0–20%) | Paid work, money pressure and lack of a quiet study space compete with study time (direction tested both ways: completing may matter more to these students) | studentInfo | Context |
| H9 | …are aged 35 or over | Job, family and caring responsibilities compete with study time | studentInfo | Context |

\* H4 and H5 are signals only for modules whose first assessment is due, and marked, by day 28
(checked in Phase 2). Otherwise they are used for diagnosis only for that module.

Other background fields (gender, highest education, disability) are reported as descriptive
withdrawal rates in the diagnosis, without a prior hypothesis.

## Analysis plan

Each step hands a defined output to the next. Phase numbers refer to the project plan.

```
Data preparation → Diagnose → Risk score → Segments & actions → Impact & measurement
                                                       ↓
                                      Dashboard + recommendations memo
```

| Step (phase) | Question | Method | Output handed on |
|---|---|---|---|
| Data understanding and preparation (2–3) | Is the data fit for purpose? | Grain, keys, row counts, missing and placeholder values per table; every cleaning rule logged; build one table per student-module-run and one per student-week | Clean analytical tables, data dictionary, cleaning log |
| Diagnose (4) | Who withdraws, when, where, and how did their behaviour differ beforehand? | (1) In-course withdrawal rate, with pre-start withdrawals shown separately and reconciled with Finance's figure; (2) withdrawals by week since module start; (3) rates by module, run and year; (4) rates by student background; (5) test of H1–H9 | Shortlist of supported signals with their strength; timing curve used to confirm the cutoff day |
| Risk score (5) | Can we identify likely withdrawers by day 28? | See *Building the risk score* below | A score and tier for every student in the risk-score population; back-test results on 2013 and 2014 |
| Segments and actions (6) | Who should tutors contact each week, and what should they do? | Risk × engagement grid; an action per segment; weekly list replayed on past module runs and capped at tutor capacity | Weekly contact list, action playbook, segment sizes |
| Impact and measurement (7) | Is it worth doing, and how would we prove it? | Scenario table of withdrawals prevented under stated assumptions; randomised pilot design | Benefit estimate (ESTIMATED); measurement plan (PLANNED) |
| Communication (8–9) | What should the business decide? | Interactive dashboard; one-page memo | Recommendation on adopting the approach and running the pilot |

**Testing a hypothesis (Phase 4)**

- Compare withdrawal rates across groups, using bands rather than a single cut-off chosen in
  advance (e.g. registration 0–7, 8–30, 31–60 and more than 60 days before the start).
- A hypothesis is **supported** when: the difference is large enough to matter (relative risk
  clearly above 1); it is unlikely to be chance (two-proportion test, adequate group sizes); it
  holds in most modules, not only one; and, where bands are used, the rate changes steadily
  across them.
- Behaviour comparisons that may shape the rules use 2013 runs only. Each withdrawer's data is
  cut at their withdrawal date, so inactivity after leaving is not counted.

**Building the risk score (Phase 5)**

1. **Shortlist:** Signal hypotheses supported on 2013 runs. Context variables enter only if
   justified in a recorded fairness decision.
2. **Rules:** turn each signal into a yes/no rule measured at day 28, with thresholds chosen
   from the 2013 bands.
3. **Points:** stronger signals earn more points (e.g. 1–3, based on relative risk). Signals
   that measure the same behaviour (e.g. H1 and H2, both activity) are checked for overlap so
   it is not counted twice.
4. **Rank and tier:** sum the points, rank students, and define tiers.
5. **Back-test on 2013:** precision, capture rate, lift and lead time at the capacity cut;
   adjust the rules and record each version in the rules iteration log.
6. **Freeze and validate:** apply the final rules unchanged to 2014 runs and compare the
   results with the success targets.

## Risks and assumptions

### Risks

| Area | Risk | Mitigation |
|---|---|---|
| Data | Formal withdrawal misses "silent dropouts" who stop studying but never withdraw | Size inactive and failing students separately in the diagnosis; state this as a limitation |
| Data | Withdrawal records are incomplete or inconsistent (e.g. "Withdrawn" status with no withdrawal date) | Check in Phase 2; every rule logged in the cleaning log with rows affected |
| Data | Few modules ran in both 2013 and 2014, so validation is thin | Check in Phase 2; if thin, use an agreed fallback (e.g. design on February runs, validate on October runs) and record it |
| Data | Many first assessments fall due after day 28 | H4 and H5 become diagnosis-only for those modules; the score relies on activity and registration signals |
| Method | Rules fit quirks of 2013 that do not repeat (overfitting) | Few, simple rules; 2014 held out and used once; validation result reported whatever it shows |
| Method | Information from after day 28 or after withdrawal leaks into signals | As-of rules in every query; data tests that check no record falls after the cutoff |
| Method | Small groups produce misleading rates | Minimum group sizes; merge bands where needed; significance tests |
| Method | Associations read as causes | Findings described as "associated with"; the causal effect of contact is tested only in the pilot |
| Business | Tutors do not use the list | List capped at capacity; reasons and a suggested action for each student; playbook reviewed with Tutor Operations |
| Business | Background variables in the score treat students unfairly | Context variables excluded unless a fairness decision is recorded and justified |
| Business | Benefits are over-claimed | Every figure labelled MEASURED, ESTIMATED, ASSUMED or PLANNED |
| Business | Conflicting churn figures reach leadership | In-course and Finance figures reconciled side by side, with a one-line explanation |
| Time | One analyst; illness or other commitments delay the work | Hour budgets per phase; optional work cut first; stakeholders told early if a date moves |

### Assumptions

| Assumption | Why it matters | How it is handled |
|---|---|---|
| OULAD records (withdrawal dates, clicks, scores) are accurate | All results rest on them | Basic consistency checks in Phase 2; issues logged |
| Patterns in OULAD's 2013–14 runs resemble LearnSphere's students today | The business scenario is hypothetical; the analysis uses a public dataset | Stated in the README; results presented as a method demonstration |
| Patterns in past runs continue in future runs | The score is designed on past data and applied to new students | Partly tested by validating on 2014; re-checking each new run is recommended |
| Clicks on learning materials reflect engagement | Offline study (e.g. printed material) is invisible in the data | Activity signals are compared within module runs; limitation stated |
| The withdrawal date is close to when the student actually disengaged | Lead time is measured to the formal withdrawal date | Withdrawal may lag disengagement, so lead time may be overstated; limitation stated |
| Tutor capacity of ~100 calls per week (~50 in deadline weeks) | Sets the list size and therefore precision and capture | Stakeholder-stated (ASSUMED); results also shown for other list sizes |
| Proactive contact can reduce withdrawal | The premise of the whole intervention | Not tested here; the pilot is designed to test it |
