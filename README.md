# SQL Saturday

One business question, one query, one takeaway, every week.

This repository holds the standalone `.sql` scripts behind my weekly **SQL Saturday** series, focusing on clean query patterns, logic traps, and source-level data quality checks across **MySQL** and **PostgreSQL**.

* **Full write-ups & context:** [DataNorth Analytics](https://datanorthanalytics.ca)
* **Updates & discussion:** [Bluesky](https://bsky.app) | [LinkedIn](https://linkedin.com)

---

## Index

| # | Date | Topic | Dialect | Script | Write-Up |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 01 | 2026-11-28 | OR vs IN (and AND/OR precedence) | MySQL | [01-or-vs-in.sql](./2026/01-or-vs-in.sql) | <a href="https://datanorthanalytics.ca/notebook/sqlsaturday-01.php" target="_blank" rel="noopener">Read Post</a> |
| 02 | 2026-12-05 | COUNT(primary_key) vs COUNT(nullable_column) | MySQL | [02-count-pk-vs-nullable.sql](./2026/02-count-pk-vs-nullable.sql) | <a href="https://datanorthanalytics.ca/notebook/sqlsaturday-02.php" target="_blank" rel="noopener">Read Post</a> |
| 03 | 2026-12-12 | Catching Disguised NULLs: GROUP BY vs IS NULL | PostgreSQL | [03-group-by-vs-is-null.sql](./2026/03-group-by-vs-is-null.sql) | <a href="https://datanorthanalytics.ca/notebook/sqlsaturday-03.php" target="_blank" rel="noopener">Read Post</a> |
| 04 | 2026-12-19 | Cleaning Messy Survey Data (Part 1): Safe Copies, Strings, CASE & Dates | PostgreSQL | [04-cleaning-survey-data-part-1.sql](./2026/04-cleaning-survey-data-part-1.sql) | <a href="https://datanorthanalytics.ca/notebook/sqlsaturday-04.php" target="_blank" rel="noopener">Read Post</a> |

## Repo Structure

```text
sql-saturday/
├── README.md
└── 2026/
    ├── 01-or-vs-in.sql
    ├── 02-count-pk-vs-nullable.sql
    ├── 03-group-by-vs-is-null.sql
    └── 04-cleaning-survey-data-part-1.sql
```

## How Each Script Is Structured

Every `.sql` file includes:
1. **The Business Question:** The real-world prompt or audit requirement.
2. **The Query:** Clean, readable SQL (with before/after comparisons when refactoring messy logic).
3. **The Takeaway:** Why the pattern matters for accuracy, maintainability, or data governance.
