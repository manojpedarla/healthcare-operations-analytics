-- ============================================================
-- Healthcare Operations Analytics
-- Step 3: Data Cleaning
-- ============================================================
-- Actions:
--   1. Convert admission date from VARCHAR to DATE format
--   2. Replace NULL department values with 'Unknown'
--   3. Standardize ambiguous/invalid gender entries to 'Unknown'
-- ============================================================

CREATE OR REPLACE TABLE patient_cleaned AS
SELECT * REPLACE (

    -- Fix 1: Convert date string to proper DATE format
    TO_DATE(patient_admission_date, 'DD-MM-YYYY') AS patient_admission_date,

    -- Fix 2: Replace NULL department with 'Unknown'
    COALESCE(department_referral, 'Unknown') AS department_referral,

    -- Fix 3: Standardize invalid gender values
    IFF(LOWER(patient_gender) = 'femaleemale', 'Unknown', patient_gender) AS patient_gender

)
FROM patient;
