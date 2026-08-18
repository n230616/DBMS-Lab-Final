USE gram_panchayat_db;

SHOW TABLES;

SELECT * FROM Citizen;
SELECT * FROM Certificate_Type;
SELECT * FROM Certificate_Application;
SELECT * FROM Panchayat_Office;

SELECT UPPER(full_name) FROM Citizen;

SELECT LOWER(village_name) FROM Citizen;

SELECT full_name, LENGTH(full_name) FROM Citizen;

SELECT reference_number, LEFT(reference_number, 4) FROM Certificate_Application;

SELECT CONCAT(c.full_name, ' - ', c.village_name) AS citizen_village
FROM Citizen c;

SELECT REPLACE(certificate_name, 'Certificate', 'Cert.') FROM Certificate_Type;

SELECT TRIM(certificate_name) FROM Certificate_Type;

SELECT SUBSTRING_INDEX(full_name, ' ', 1) AS first_name FROM Citizen;

SELECT CONCAT('Citizen : ', c.full_name, CHAR(10), 'Village : ', c.village_name) AS citizen_info
FROM Citizen c;

SELECT * FROM Certificate_Application
WHERE reference_number LIKE 'GP2026%';

SELECT application_id, ROUND(fee_paid) FROM Certificate_Application;

SELECT ABS(processing_days - 10) FROM Certificate_Type;

SELECT POWER(processing_days, 2) FROM Certificate_Type;

SELECT MOD(processing_days, 3) FROM Certificate_Type;

SELECT ROUND(application_fee, 1) FROM Certificate_Type;

SELECT CEIL(application_fee), FLOOR(application_fee) FROM Certificate_Type;

SELECT FLOOR(1 + RAND() * 100);

SELECT SQRT(processing_days) FROM Certificate_Type;

SELECT processing_days * 2 FROM Certificate_Type;

SELECT CURDATE();

SELECT NOW();

SELECT application_id, YEAR(application_date) FROM Certificate_Application;

SELECT application_id, MONTH(application_date) FROM Certificate_Application;

SELECT application_id, DAY(application_date) FROM Certificate_Application;

SELECT ca.application_id, DATE_ADD(ca.application_date, INTERVAL ct.processing_days DAY) AS expected_issue_date
FROM Certificate_Application ca
JOIN Certificate_Type ct ON ca.certificate_name = ct.certificate_name;

SELECT application_id, DATE_ADD(application_date, INTERVAL 30 DAY) FROM Certificate_Application;

SELECT application_id, DATE_SUB(application_date, INTERVAL 7 DAY) FROM Certificate_Application;

SELECT application_id, DATEDIFF(CURDATE(), application_date) FROM Certificate_Application;

SELECT * FROM Certificate_Application
WHERE YEAR(application_date) = YEAR(CURDATE());

SELECT application_id, CAST(fee_paid AS SIGNED) FROM Certificate_Application;

SELECT application_id, CAST(fee_paid AS CHAR) FROM Certificate_Application;

SELECT application_id, CAST(application_date AS DATETIME) FROM Certificate_Application;

SELECT certificate_type_id, CAST(processing_days AS DECIMAL(8,2)) FROM Certificate_Type;

SELECT application_id, CONVERT(fee_paid, CHAR) FROM Certificate_Application;

SELECT certificate_type_id, application_fee + CAST(processing_days AS DECIMAL(8,2)) AS combined_value
FROM Certificate_Type;