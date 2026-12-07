# SQL Saturday

One business question, one query, one takeaway, every week.

This repository holds the standalone `.sql` scripts behind my weekly **SQL Saturday** series, focusing on clean query patterns, logic traps, and source-level data quality checks across **MySQL** and **PostgreSQL**.

* **Full write-ups & context:** [DataNorth Analytics](https://datanorthanalytics.ca)
* **Updates & discussion:** [Bluesky](https://bsky.app/profile/shawncarron.bsky.social) | [LinkedIn](https://www.linkedin.com/in/shawncarron/)

---

## Index

| # | Date | Topic | Dialect | Script | Write-Up |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 01 | 2026-11-28 | OR vs IN (and AND/OR precedence) | MySQL | [01-or-vs-in.sql](./2026/01-or-vs-in.sql) | [Read Post](https://datanorthanalytics.ca/notebook/sqlsaturday-01.php) |
| 02 | 2026-12-05 | COUNT(primary_key) vs COUNT(nullable_column) | MySQL | [02-count-pk-vs-nullable.sql](./2026/02-count-pk-vs-nullable.sql) <br> [sample table](./2026/sql_saturday_02_sample.sql) | [Read Post](https://datanorthanalytics.ca/notebook/sqlsaturday-02.php) |

---

## Repo Structure

```text
sql-saturday/
├── README.md
└── 2026/
    ├── 01-or-vs-in.sql
    ├── 02-count-pk-vs-nullable.sql
    └── sql_saturday_02_sample.sql
```

## How Each Script Is Structured

Every `.sql` file includes:
1. **The Business Question:** The real-world prompt or audit requirement.
2. **The Query:** Clean, readable SQL (with before/after comparisons when refactoring messy logic).
3. **The Takeaway:** Why the pattern matters for accuracy, maintainability, or data governance.
