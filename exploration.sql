-- ============================================================
-- Healthcare Operations Analytics
-- Step 2: Exploratory Data Analysis
-- ============================================================

-- Sample of data
SELECT * FROM patient LIMIT 10;

-- Total row count
SELECT COUNT(*) FROM patient;

-- Check null values across all columns
SELECT
    COUNT(*)                                        AS total_rows,
    COUNT_IF(patient_admission_date IS NULL)        AS date_nulls,
    COUNT_IF(patient_admission_time IS NULL)        AS time_nulls,
    COUNT_IF(patient_age IS NULL)                   AS age_nulls,
    COUNT_IF(patient_gender IS NULL)                AS gender_nulls,
    COUNT_IF(patient_race IS NULL)                  AS race_nulls,
    COUNT_IF(department_referral IS NULL)           AS department_nulls,
    COUNT_IF(patient_admission_flag IS NULL)        AS admission_flag_nulls,
    COUNT_IF(patient_waittime IS NULL)              AS waittime_nulls,
    COUNT_IF(patient_satisfaction_score IS NULL)    AS satisfaction_nulls,
    COUNT_IF(visit_type IS NULL)                    AS visit_nulls,
    COUNT_IF(doctor_id IS NULL)                     AS doctor_nulls
FROM patient_cleaned;

-- Date range of patient encounters
SELECT
    MIN(patient_admission_date) AS start_date,
    MAX(patient_admission_date) AS end_date
FROM patient_cleaned;

-- Patient distribution by department
SELECT
    department_referral,
    COUNT(*) AS total_patients
FROM patient_cleaned
GROUP BY department_referral
ORDER BY total_patients DESC;

-- Patient distribution by gender
SELECT
    patient_gender,
    COUNT(*) AS total_patients
FROM patient_cleaned
GROUP BY patient_gender
ORDER BY total_patients DESC;

-- Doctor table sample
SELECT * FROM doctor LIMIT 10;

-- Doctors per department
SELECT
    department,
    COUNT(doctor_id) AS number_of_doctors
FROM doctor
GROUP BY department
ORDER BY number_of_doctors DESC;
