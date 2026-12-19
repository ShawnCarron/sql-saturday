-- =====================================================================
-- SQL Saturday #04: Cleaning Messy Survey Data in PostgreSQL (Part 1)
-- Safe Copies, Strings, CASE & Dates
-- Date:    2026-12-19
-- Dialect: PostgreSQL
-- Post:    [link to post on datanorthanalytics.ca]
--
-- Walkthrough of a real cleaning session, not a one-click script.
-- Steps 3 and 4 run inside a single transaction (BEGIN in Step 3,
-- COMMIT at the end of Step 4).
--
-- Dataset: [tutorial / dataset credit]
-- Table:   survey_dataset_messy (106 rows, 100 unique customers)
-- =====================================================================


-- ---------------------------------------------------------------------
-- Step 1: Inspect, Copy & Set Baseline Sanity Checks
-- ---------------------------------------------------------------------

-- initial data inspection, see what columns/data I am working with and the 
-- state of the data health.

SELECT * FROM survey_dataset_messy;

-- create a copy of the table, always have a raw table left untouched and work 
-- on a separate copy. Always. 
CREATE TABLE survey_dataset_messy_clean AS
	SELECT * FROM survey_dataset_messy;

-- check new table to see if everything came over correctly.
SELECT * FROM survey_dataset_messy_clean;

-- start sanity checks

-- get row count to compare later, we might lose duplicate rows which is fine.
-- 106 rows
SELECT count(*)
FROM survey_dataset_messy_clean;

-- get customer count to ensure we do not drop customers.
-- We have 100 at the beginning, we should finish with 100.
-- 100 customers
SELECT	count(DISTINCT "customer_id") AS customer_count
FROM survey_dataset_messy_clean;


-- ---------------------------------------------------------------------
-- Step 2: Trim Whitespace & Standardize Case & Start A Transaction
-- ---------------------------------------------------------------------

-- starting with the rewards_member to get them all in the same case
-- convert to uppercase and trim any leading or trailing spaces
SELECT rewards_member, trim(upper(rewards_member)) AS reward_members_clean
FROM survey_dataset_messy_clean;

-- trim the free_text column for leading or trailing spaces
SELECT	freetext_response, trim(freetext_response) AS freetext_response_clean
FROM survey_dataset_messy_clean;

-- start a transaction so we can roll back the changes if required.
BEGIN;

-- update the cleaned columns
UPDATE survey_dataset_messy_clean
SET rewards_member = trim(upper(rewards_member)),
freetext_response = trim(freetext_response);

-- check to see if the changes took and look as we expect
SELECT DISTINCT rewards_member FROM survey_dataset_messy_clean;

SELECT freetext_response FROM survey_dataset_messy_clean;

-- commit changes or use ROLLBACK; to roll everything back.
COMMIT;
-- ROLLBACK;


-- ---------------------------------------------------------------------
-- Step 3: Standardize Service Feedback with CASE & ILIKE
-- ---------------------------------------------------------------------

-- starting TRANSACTION for rest of the cleaning process. 
BEGIN;

-- standardize the feedback entries using case statement
SELECT DISTINCT 
	service_feedback,
	CASE WHEN service_feedback ILIKE ANY (ARRAY['%excellent%', '%great%']) THEN 'Excellent'
	WHEN service_feedback ILIKE '%good%' THEN 'Good'
	WHEN service_feedback ILIKE '%average%' THEN 'Average'
	WHEN service_feedback ILIKE '%poor%' THEN 'Poor'
	ELSE 'check logic'
	END AS service_feedback_clean
FROM survey_dataset_messy_clean;

-- update table with the cleaned service_feedback column
UPDATE	survey_dataset_messy_clean
SET service_feedback =
	CASE WHEN service_feedback ILIKE ANY (ARRAY['%excellent%', '%great%']) THEN 'Excellent'
	WHEN service_feedback ILIKE '%good%' THEN 'Good'
	WHEN service_feedback ILIKE '%average%' THEN 'Average'
	WHEN service_feedback ILIKE '%poor%' THEN 'Poor'
	END;

-- check update and verify distinct values in the column
SELECT DISTINCT service_feedback FROM survey_dataset_messy_clean;


-- ---------------------------------------------------------------------
-- Step 4: Normalize Text Dates & Convert Column Type to DATE
-- ---------------------------------------------------------------------

-- normalize the date column
SELECT	
	survey_date, cast(survey_date AS date) AS survey_date_clean
FROM survey_dataset_messy_clean;

-- standardize the date string format in the column
UPDATE survey_dataset_messy_clean
SET survey_date = cast(survey_date AS date);

-- convert the column data type from text to date
ALTER TABLE survey_dataset_messy_clean
ALTER COLUMN survey_date TYPE date
USING	CAST(survey_date AS date);

-- verify the updated date column and table state
SELECT * 
FROM survey_dataset_messy_clean;

COMMIT;
