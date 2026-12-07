USE hospital_analytics;

-- 1. Overall Hospital KPIs
SELECT 
    COUNT(*) AS total_patients,
    ROUND(SUM(billing_amount), 2) AS total_revenue,
    ROUND(AVG(billing_amount), 2) AS avg_treatment_cost,
    ROUND(AVG(length_of_stay), 1) AS avg_stay_days
FROM patient_records;

-- 2. Treatment Cost & Stay Duration by Medical Condition
SELECT 
    medical_condition,
    COUNT(*) AS patient_count,
    ROUND(AVG(billing_amount), 2) AS avg_billing,
    ROUND(AVG(length_of_stay), 1) AS avg_stay_days
FROM patient_records
GROUP BY medical_condition
ORDER BY avg_billing DESC;

-- 3. Admission Type Breakdown (Emergency vs. Urgent vs. Elective)
SELECT 
    admission_type,
    COUNT(*) AS total_admissions,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM patient_records), 2) AS pct_share,
    ROUND(AVG(billing_amount), 2) AS avg_cost
FROM patient_records
GROUP BY admission_type
ORDER BY total_admissions DESC;

-- 4. Insurance Provider Billing Volume & Average Claim
SELECT 
    insurance_provider,
    COUNT(*) AS total_claims,
    ROUND(SUM(billing_amount), 2) AS total_billed,
    ROUND(AVG(billing_amount), 2) AS avg_claim_amount
FROM patient_records
GROUP BY insurance_provider
ORDER BY total_billed DESC;

-- 5. High-Risk Abnormal Test Cases by Condition & Age Group
SELECT 
    medical_condition,
    age_group,
    COUNT(*) AS abnormal_cases,
    ROUND(AVG(billing_amount), 2) AS avg_cost
FROM patient_records
WHERE test_results = 'Abnormal'
GROUP BY medical_condition, age_group
ORDER BY abnormal_cases DESC
LIMIT 10;

-- 6. Top 5 Hospitals by Patient Volume (Window Function)
SELECT 
    hospital,
    COUNT(*) AS patient_volume,
    ROUND(AVG(billing_amount), 2) AS avg_cost,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS volume_rank
FROM patient_records
GROUP BY hospital
LIMIT 5;
