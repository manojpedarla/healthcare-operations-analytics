# 🏥 Healthcare Operations Analytics

**Tools:** SQL · Snowflake  
**Domain:** Healthcare · Operations  
**Duration:** 15 months of patient data (Apr 2023 – Oct 2024)

---

## Business Problem

A medium-sized hospital network was experiencing increasing operational strain due to rising patient volumes and growing complexity in care delivery. Leadership observed inconsistencies in how patients move through the system — from arrival to final disposition — but the exact causes were unclear.

Despite data being captured across patient encounters, it had not been systematically analyzed to support decision-making.

**Primary Business Question:**  
*How can the hospital leverage patient flow data to identify operational inefficiencies, improve patient experience, and optimize resource allocation across departments?*

---

## Dataset

| Feature | Description |
|---|---|
| Records | 9,000+ patient encounter records |
| Date Range | April 2023 – October 2024 |
| Patient Demographics | Age, Gender, Race |
| Visit Details | Admission Date & Time, Visit Type (Emergency / Walk-in / Scheduled) |
| Operational Metrics | Department Referral, Wait Time |
| Outcome Variables | Admission Flag (Admitted / Not Admitted) |
| Experience Metrics | Patient Satisfaction Score |
| Relational Data | Doctor ID linked to doctor details (shift, department) |

---

## Project Structure

```
healthcare-operations-analytics/
│
├── sql/
│   ├── 01_setup/
│   │   └── setup.sql           # Warehouse, database, schema creation
│   ├── 02_exploration/
│   │   └── exploration.sql     # EDA: null checks, distributions, date range
│   ├── 03_cleaning/
│   │   └── cleaning.sql        # Date conversion, null handling, gender fix
│   └── 04_analysis/
│       └── analysis.sql        # 10 business SQL transactions
│
└── README.md
```

---

## Approach

### 1. Exploratory Data Analysis
- Validated total records and date range
- Identified ~13% missing satisfaction scores (non-response, not errors)
- Found NULL values in department and doctor_id columns
- Detected date column stored as VARCHAR requiring transformation
- Discovered inconsistent gender entries

### 2. Data Cleaning
- Converted `patient_admission_date` from VARCHAR to DATE format
- Replaced NULL department values with `'Unknown'`
- Standardized invalid gender entries to `'Unknown'`
- Retained NULLs in satisfaction score and doctor_id to preserve data integrity

### 3. Business Analysis (10 SQL Transactions)

| # | Business Question | Key Insight |
|---|---|---|
| Q1 | Patient volume trends over time | Stable monthly volume, clear year-over-year growth |
| Q2 | Visit type distribution | Balanced across types; slight Emergency skew |
| Q3 | Average wait time by department | System-wide high waits — not isolated to one dept |
| Q4 | % patients waiting >30 minutes | Considerable portion exceeds acceptable thresholds |
| Q5 | Peak arrival hours | Mild peaks; no sharp daily spike |
| Q6 | Department-hour bottlenecks | Neurology nights & Physiotherapy mornings are hotspots |
| Q7 | Patient satisfaction by department | Consistently low across all departments |
| Q8 | Admission rates by department | Uniform rates (~48–51%) — no department bias |
| Q9 | Wait time vs admission likelihood | Correlation exists but wait time is not a direct predictor |
| Q10 | Shift-based patient load & wait time | Night shift doctors handle disproportionately more patients |

---

## Key Findings

- **Wait times are a system-wide problem**, not isolated to any single department
- **Department-hour bottlenecks** exist at specific intersections (Neurology nights, Physiotherapy mornings)
- **Night shift staffing is misaligned** with patient demand — night doctors carry more load
- **Admission rates are uniform** across departments (~48–51%), ruling out department-level bias
- **Patient satisfaction is consistently low** across the board, linked to wait time inefficiencies

---

## Recommendations

1. **Reduce wait times below 30 minutes** — Optimize triage and intake processes
2. **Fix department-hour bottlenecks** — Target Neurology nights and Physiotherapy mornings specifically
3. **Rebalance staffing across shifts** — Align doctor assignments with actual patient demand patterns
4. **Improve process efficiency before adding capacity** — Delays are driven by workflow issues, not volume spikes

---

## How to Run

1. Log into your Snowflake account
2. Run `sql/01_setup/setup.sql` to create the environment
3. Load your patient and doctor data into the schema
4. Run `sql/02_exploration/exploration.sql` for EDA
5. Run `sql/03_cleaning/cleaning.sql` to create the cleaned table
6. Run `sql/04_analysis/analysis.sql` for all business insights
