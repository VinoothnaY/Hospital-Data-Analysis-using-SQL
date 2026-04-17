use hospital_management;
SELECT 
    *
FROM
    billing;
/*Total revenue*/
SELECT 
    SUM(amount)
FROM
    billing;
/*Revenue by treatment*/
SELECT 
    treatment_type, SUM(amount)
FROM
    billing
GROUP BY treatment_type;
/*Top 5 patients*/
SELECT 
    patient_name, SUM(amount) AS total
FROM
    billing
GROUP BY patient_name
ORDER BY total DESC
LIMIT 5;
/*Payment status count*/
SELECT 
    payment_status, COUNT(*)
FROM
    billing
GROUP BY payment_status;
/*Monthly revenue*/
SELECT 
    MONTH(date), SUM(amount)
FROM
    billing
GROUP BY MONTH(date);