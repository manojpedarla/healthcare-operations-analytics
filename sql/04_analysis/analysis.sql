-- ============================================================
-- Healthcare Operations Analytics
-- Step 4: Business Analysis (10 SQL Transactions)
-- ============================================================


-- Q1: How has patient volume changed over time?
--     Monthly and yearly patient encounter counts to identify trends.
-- Insight: Stable monthly volume with a clear year-over-year upward trend.
-- ------------------------------------------------------------

-- Monthly breakdown
SELECT
    EXTRACT(YEAR  FROM patient_admission_date) AS year,
    EXTRACT(MONTH FROM patient_admission_date) AS month,
    COUNT(*) AS patient_volume
FROM patient_cleaned
GROUP BY year, month
ORDER BY year, month;

-- Yearly summary
SELECT
    EXTRACT(YEAR FROM patient_admission_date) AS year,
    COUNT(*) AS patient_volume
FROM patient_cleaned
GROUP BY year
ORDER BY year;


-- Q2: How does patient volume vary by visit type?
--     (Emergency vs Walk-in vs Scheduled)
-- Insight: Balanced across all types with a slight skew toward Emergency.
-- ------------------------------------------------------------

SELECT
    visit_type,
    COUNT(*) AS total_patients
FROM patient_cleaned
GROUP BY visit_type
ORDER BY total_patients DESC;


-- Q3: What is the average wait time across the hospital and by department?
-- Insight: System-wide high wait times with minor variation between departments.
-- ------------------------------------------------------------

-- Hospital-wide average
SELECT ROUND(AVG(patient_waittime), 2) AS hospital_avg_wait_time
FROM patient_cleaned;

-- By department
SELECT
    department_referral,
    ROUND(AVG(patient_waittime), 2) AS avg_wait_time
FROM patient_cleaned
GROUP BY department_referral
ORDER BY avg_wait_time DESC;


-- Q4: What percentage of patients wait more than 30 minutes?
-- Insight: A considerable portion of patients exceed acceptable wait thresholds.
-- ------------------------------------------------------------

SELECT
    ROUND(100 * COUNT_IF(patient_waittime > 30) / COUNT(*), 2) AS pct_over_30_mins
FROM patient_cleaned;


-- Q5: What are the peak hours for patient arrivals?
-- Insight: Arrivals are fairly even throughout the day with mild peaks.
-- ------------------------------------------------------------

SELECT
    EXTRACT(HOUR FROM patient_admission_time) AS hour_of_day,
    COUNT(*) AS patient_volume
FROM patient_cleaned
GROUP BY hour_of_day
ORDER BY hour_of_day;


-- Q6: Which department & hour combinations experience the highest wait times?
-- Insight: Specific department-time intersections drive operational strain
--          (e.g., Neurology nights, Physiotherapy mornings).
-- ------------------------------------------------------------

SELECT
    department_referral,
    EXTRACT(HOUR FROM patient_admission_time) AS hour_of_day,
    ROUND(AVG(patient_waittime), 2) AS avg_wait_time
FROM patient_cleaned
GROUP BY department_referral, hour_of_day
ORDER BY avg_wait_time DESC;


-- Q7: How does patient satisfaction vary by department?
-- Insight: Satisfaction is consistently low across all departments.
-- ------------------------------------------------------------

SELECT
    department_referral,
    ROUND(AVG(patient_satisfaction_score), 2) AS avg_satisfaction_score
FROM patient_cleaned
WHERE patient_satisfaction_score IS NOT NULL
GROUP BY department_referral
ORDER BY avg_satisfaction_score DESC;


-- Q8: How do admission rates differ across departments?
-- Insight: Admission rates are nearly uniform across departments (~48-51%),
--          eliminating department bias as a factor.
-- ------------------------------------------------------------

SELECT
    department_referral,
    ROUND(100 * COUNT_IF(patient_admission_flag = 'Admission') / COUNT(*), 2) AS admission_rate_pct
FROM patient_cleaned
GROUP BY department_referral
ORDER BY admission_rate_pct DESC;


-- Q9: Is there a relationship between wait time and likelihood of admission?
-- Insight: Longer waits show some correlation with admissions
--          but are not a direct predictor.
-- ------------------------------------------------------------

SELECT
    CASE
        WHEN patient_waittime >= 30 THEN 'Long Wait (30+ mins)'
        WHEN patient_waittime >= 15 THEN 'Medium Wait (15-29 mins)'
        ELSE 'Short Wait (<15 mins)'
    END AS wait_category,
    COUNT_IF(patient_admission_flag = 'Admission') AS admissions,
    COUNT(*) AS total_patients,
    ROUND(100 * COUNT_IF(patient_admission_flag = 'Admission') / COUNT(*), 2) AS admission_rate_pct
FROM patient_cleaned
GROUP BY wait_category
ORDER BY admissions DESC;


-- Q10: How do different doctor shifts compare in patient load and wait time?
-- Insight: Night shift doctors handle disproportionately more patients,
--          indicating staffing misalignment with demand.
-- ------------------------------------------------------------

SELECT
    d.shift_type,
    COUNT(p.patient_id)              AS patient_volume,
    ROUND(AVG(p.patient_waittime), 2) AS avg_wait_time
FROM patient_cleaned p
JOIN doctor d ON p.doctor_id = d.doctor_id
GROUP BY d.shift_type
ORDER BY avg_wait_time DESC;
