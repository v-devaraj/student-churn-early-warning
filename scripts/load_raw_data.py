"""
Load the raw OULAD CSV files into DuckDB, one table per file.

Every column is loaded as text so the raw tables stay an exact copy of the
files. Types and missing values ('?') are fixed later, in staging.

Run from the project folder, after scripts/download_data.py:
    uv run python scripts/load_raw_data.py
"""

from pathlib import Path

import duckdb

# Settings
RAW_DIR = Path("data/raw")
DB_PATH = Path("oulad.duckdb")

# Table name -> file name
RAW_TABLES = {
    "raw_assessments": "assessments.csv",
    "raw_courses": "courses.csv",
    "raw_student_assessment": "studentAssessment.csv",
    "raw_student_info": "studentInfo.csv",
    "raw_student_registration": "studentRegistration.csv",
    "raw_student_vle": "studentVle.csv",
    "raw_vle": "vle.csv",
}

with duckdb.connect(DB_PATH) as con:
    for table_name, file_name in RAW_TABLES.items():
        # Replacing the table makes the script safe to run again
        con.execute(f"""
            CREATE OR REPLACE TABLE {table_name} AS
            SELECT *
            FROM read_csv('{RAW_DIR / file_name}', header = true, all_varchar = true)
        """)

        row_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
        print(f"Loaded {row_count:,} rows into {table_name}")
