CREATE DATABASE healthcare_db;
USE healthcare_db;

-- 1. Total Patients : 
SELECT COUNT(*) AS total_patients
FROM patient;

-- 2. Total Doctors :
SELECT COUNT(*) AS total_doctors
FROM doctor;

-- 3. Total Visits :
SELECT COUNT(*) AS total_visits
FROM visits;

-- 4. Average Age of Patients :
SELECT AVG(age) AS avg_age
FROM patient;

-- 5. Top 5 Diagnosed Conditions :
SELECT `Diagnosis`, COUNT(*) AS total_cases
FROM visits
GROUP BY `Diagnosis`
ORDER BY total_cases DESC
LIMIT 5;

-- 6. Follow-Up Rate :
SELECT 
    (SUM(CASE 
            WHEN `Follow Up Required` = 'Yes' THEN 1 
            ELSE 0 
        END) * 100.0 / COUNT(*)) AS follow_up_rate
FROM visits;

-- 7. Treatment Cost Per Visit (Avg.) :
SELECT AVG(total_cost) AS avg_treatment_cost_per_visit
FROM (
    SELECT `Visit ID`, SUM(`Treatment Cost`) AS total_cost
    FROM treatments
    GROUP BY `Visit ID`
) t;

-- 8. Total Lab Tests Conducted :
SELECT COUNT(*) AS total_lab_tests
FROM lab_results;

-- 9. Percentage of Abnormal Lab Results :
SELECT 
    (SUM(CASE 
            WHEN `Test Result` = 'Abnormal' THEN 1 
            ELSE 0 
        END) * 100.0 / COUNT(*)) AS abnormal_percentage
FROM lab_results;

-- 10. Doctor Workload (Avg Patients Per Doctor) :
SELECT AVG(patient_count) AS avg_patients_per_doctor
FROM (
    SELECT `Doctor ID`, COUNT(DISTINCT `Patient ID`) AS patient_count
    FROM visits
    GROUP BY `Doctor ID`
) d;

-- 11. Total Revenue - Sum(Treatment Cost) + Sum (Visit Charges)
SELECT 
    SUM(`Treatment Cost`) + SUM(`Cost`) AS total_revenue
FROM treatments;








