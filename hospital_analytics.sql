-- =====================================================================
-- PROJECT: Hospital Admissions Simplified & Resource Optimization
-- DEVELOPER: Sahil Akhtar (MHA, Data Analyst Intern)
-- DATABASE TYPE: SQL (MySQL / PostgreSQL / SQL Server)
-- =====================================================================

-- 1. Database and Table Creation
CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Hospital_Data (
    Patient_ID INT PRIMARY KEY,
    Admission_Date DATE,
    Discharge_Date DATE,
    Department VARCHAR(50),
    Primary_Diagnosis VARCHAR(100),
    Total_Billing_Amount DECIMAL(10, 2)
);

-- 2. Data Insertion
INSERT INTO Hospital_Data VALUES 
(1001, '2026-01-01', '2026-01-05', 'ICU', 'Heart Attack', 150000.00),
(1002, '2026-01-02', '2026-01-03', 'OPD', 'Viral Fever', 5000.00),
(1003, '2026-01-05', '2026-01-12', 'Cardiology', 'Heart Failure', 220000.00),
(1004, '2026-02-10', '2026-02-12', 'General Ward', 'Malaria', 15000.00),
(1005, '2026-02-15', '2026-02-25', 'ICU', 'Brain Stroke', 310000.00),
(1006, '2026-03-01', '2026-03-04', 'OPD', 'Viral Fever', 4500.00),
(1007, '2026-03-12', '2026-03-22', 'Cardiology', 'Heart Failure', 240000.00);

-- 3. Analytics Queries (Business Insights Generation)
-- Department-wise Total Revenue Generated
SELECT 
    Department,
    SUM(Total_Billing_Amount) AS Total_Revenue,
    COUNT(Patient_ID) AS Total_Patients
FROM Hospital_Data
GROUP BY Department
ORDER BY Total_Revenue DESC;
