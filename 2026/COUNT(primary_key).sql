-- SQL Saturday #02: COUNT(primary_key) vs COUNT(nullable_column)
-- Write-up: https://datanorthanalytics.ca/notebook/sqlsaturday-02.php
--
-- The Question:
--   Count how many films sit in each MPAA rating category
--   (G, PG, PG-13, R, NC-17), including whether any films
--   are missing a rating altogether.
--
-- The Takeaway:
--   With no NULLs, both queries return the same counts. When NULLs
--   exist, COUNT(film_id) shows the true size of the NULL group,
--   while COUNT(rating) shows 0 and hides the missing data. When you
--   need to know whether data is missing, count the primary key or
--   use COUNT(*), not the column you're checking.
--
-- Data:
--   Run against mavenmovies.film for the no-NULL results, or against
--   sql_saturday_02.film (created by sql_saturday_02_sample.sql) to
--   see the NULL bucket with 15 unrated films.

USE sql_saturday_02;

-- Query #1: COUNT(primary_key)
SELECT
    f.rating AS Rating,
    COUNT(f.film_id) AS "Rating Count"
FROM film f
GROUP BY f.rating;

-- Query #2: COUNT(nullable_column)
SELECT
    f.rating AS Rating,
    COUNT(f.rating) AS "Rating Count"
FROM film f
GROUP BY f.rating;

-- Follow-up: find the films missing a rating
SELECT f.film_id, f.title
FROM film f
WHERE f.rating IS NULL
ORDER BY f.film_id;