# Student Churn Early Warning

Who withdraws from online courses, when and why, and can we spot them early enough to help?

**Status:** in progress. Setup is complete and a first churn count is available;
data understanding is next.

The business scenario is hypothetical. It is used to frame an analysis of the public
Open University Learning Analytics Dataset (OULAD).

## How to reproduce

You need [Git](https://git-scm.com/) and [uv](https://docs.astral.sh/uv/). Tested on
Ubuntu (WSL2).

```bash
# 1. Get the code
git clone https://github.com/v-devaraj/student-churn-early-warning.git
cd student-churn-early-warning

# 2. Install Python and the exact library versions
uv sync

# 3. Download the raw data into data/raw/
uv run python scripts/download_data.py

# 4. Load the CSV files into a local DuckDB database
uv run python scripts/load_raw_data.py

# 5. Calculate the churn rates
uv run duckdb -box oulad.duckdb < sql/00_churn_reconciliation.sql
```

Step 5 should show an overall withdrawal rate of 30.9% and an in-course churn rate
of 23.65%. The raw data and the database file are not stored in this repository;
steps 3 and 4 create them.

## Documentation

- [Problem statement](docs/01_problem_statement.md): business question, churn
  definition, hypotheses and analysis plan
- [Metrics register](docs/metrics_register.md): every reported number, its
  definition and the file that produces it

## Data and licence

Kuzilek J., Hlosta M., Zdrahal Z. (2017), *Open University Learning Analytics dataset*,
Scientific Data 4:170171. Downloaded from the
[UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/349/open+university+learning+analytics+dataset)
and used under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
