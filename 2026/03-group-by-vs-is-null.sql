-- =============================================================
-- SQL Saturday #03: Catching Disguised NULLs
-- Why GROUP BY beats WHERE IS NULL
-- https://datanorthanalytics.ca
--
-- Runs in PostgreSQL, MySQL and DuckDB.
-- =============================================================

-- -------------------------------------------------------------
-- Sample table: billing_accounts (60 rows)
-- payment_method is missing on 18 accounts:
--   9 true NULLs, plus 9 placeholders: 'NULL' (2), 'N/A' (2),
--   '' (2), 'none' (1), '-' (1), ' ' (1)
-- -------------------------------------------------------------

DROP TABLE IF EXISTS billing_accounts;

CREATE TABLE billing_accounts (
    account_id      INT PRIMARY KEY,
    customer_name   VARCHAR(60) NOT NULL,
    account_opened  DATE NOT NULL,
    payment_method  VARCHAR(30)
);

INSERT INTO billing_accounts (account_id, customer_name, account_opened, payment_method) VALUES
    (1001, 'Hannah Brown', '2024-06-05', NULL),
    (1002, 'Hannah Wong', '2025-06-15', 'Pre-Authorized Debit'),
    (1003, 'Logan Brown', '2025-08-13', 'Credit Card'),
    (1004, 'Owen Tremblay', '2023-03-23', NULL),
    (1005, 'Ella Tremblay', '2026-02-18', 'Pre-Authorized Debit'),
    (1006, 'Leah Clark', '2024-10-20', 'Credit Card'),
    (1007, 'Jack Young', '2023-03-22', 'Cheque'),
    (1008, 'Ava Smith', '2025-06-25', 'Pre-Authorized Debit'),
    (1009, 'Leah Campbell', '2024-02-06', 'NULL'),
    (1010, 'Noah Wilson', '2026-06-06', 'N/A'),
    (1011, 'Olivia Clark', '2024-07-06', 'E-Transfer'),
    (1012, 'Caleb Tremblay', '2025-08-17', 'Credit Card'),
    (1013, 'Ryan MacDonald', '2024-03-18', 'Pre-Authorized Debit'),
    (1014, 'Noah Murphy', '2026-12-16', 'Credit Card'),
    (1015, 'Olivia Campbell', '2023-05-22', 'Credit Card'),
    (1016, 'Chloe Martin', '2026-04-06', 'E-Transfer'),
    (1017, 'Ryan Roy', '2025-11-05', 'Credit Card'),
    (1018, 'Ethan Scott', '2023-05-05', 'Cheque'),
    (1019, 'Logan Scott', '2023-04-27', NULL),
    (1020, 'Sophie Lee', '2025-10-25', 'Pre-Authorized Debit'),
    (1021, 'Grace Scott', '2026-05-05', 'E-Transfer'),
    (1022, 'Hannah Bouchard', '2025-03-25', 'Cheque'),
    (1023, 'Liam Brown', '2024-12-01', NULL),
    (1024, 'Owen Bouchard', '2025-11-08', NULL),
    (1025, 'Caleb Wong', '2025-11-13', 'Pre-Authorized Debit'),
    (1026, 'Ethan Lee', '2024-02-13', 'Credit Card'),
    (1027, 'Emma Wilson', '2023-11-15', 'Pre-Authorized Debit'),
    (1028, 'Ethan Roy', '2023-11-10', NULL),
    (1029, 'Ethan Campbell', '2025-07-16', 'Pre-Authorized Debit'),
    (1030, 'Mia Morin', '2024-03-06', ' '),
    (1031, 'Ryan Johnson', '2023-10-23', 'NULL'),
    (1032, 'Logan Martin', '2023-07-15', 'E-Transfer'),
    (1033, 'Noah Brown', '2024-12-08', 'E-Transfer'),
    (1034, 'Owen Morin', '2025-12-02', ''),
    (1035, 'Mia Brown', '2024-05-24', ''),
    (1036, 'Chloe Clark', '2026-10-04', 'Credit Card'),
    (1037, 'Hannah Morin', '2023-09-20', 'Cheque'),
    (1038, 'Jack Clark', '2025-05-23', 'Credit Card'),
    (1039, 'Hannah Johnson', '2023-10-27', 'Credit Card'),
    (1040, 'Jack Johnson', '2025-02-11', 'Credit Card'),
    (1041, 'Grace Gagnon', '2023-11-03', 'Pre-Authorized Debit'),
    (1042, 'Nathan Clark', '2023-11-21', 'Cheque'),
    (1043, 'Nathan Scott', '2026-07-03', 'Pre-Authorized Debit'),
    (1044, 'Mia Tremblay', '2023-11-14', 'none'),
    (1045, 'Olivia MacDonald', '2025-12-19', 'Credit Card'),
    (1046, 'Ryan Wong', '2026-04-13', 'Credit Card'),
    (1047, 'Ryan Anderson', '2026-04-21', 'E-Transfer'),
    (1048, 'Noah Martin', '2026-03-16', NULL),
    (1049, 'Sophie Morin', '2024-08-21', 'Credit Card'),
    (1050, 'Leah Morin', '2025-04-16', 'E-Transfer'),
    (1051, 'Ella Brown', '2025-10-13', 'N/A'),
    (1052, 'Logan Tremblay', '2024-06-07', NULL),
    (1053, 'Chloe Brown', '2024-02-18', 'Credit Card'),
    (1054, 'Ava Roy', '2025-10-13', 'E-Transfer'),
    (1055, 'Nathan Gagnon', '2024-12-14', 'Pre-Authorized Debit'),
    (1056, 'Lucas Anderson', '2025-11-19', 'Cheque'),
    (1057, 'Lucas Taylor', '2023-01-11', '-'),
    (1058, 'Logan Taylor', '2024-11-17', NULL),
    (1059, 'Lucas MacDonald', '2025-12-13', 'Pre-Authorized Debit'),
    (1060, 'Ava Brown', '2026-07-14', 'Credit Card');


-- -------------------------------------------------------------
-- Query #1: The Trap (WHERE IS NULL)
-- Returns 9. Only true NULLs are counted.
-- -------------------------------------------------------------

SELECT
    COUNT(account_id) AS missing_count
FROM billing_accounts
WHERE payment_method IS NULL;

-- -------------------------------------------------------------
-- Query #2: The Profile (GROUP BY the Column)
-- Shows every distinct value, including the placeholders.
-- -------------------------------------------------------------

SELECT
    payment_method,
    COUNT(account_id) AS record_count
FROM billing_accounts
GROUP BY payment_method
ORDER BY record_count DESC;
