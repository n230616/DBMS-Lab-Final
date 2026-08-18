USE gram_panchayat_db;

SHOW TABLES;

SELECT * FROM Citizen;
SELECT * FROM Certificate_Type;
SELECT * FROM Panchayat_Office;
SELECT * FROM Certificate_Application;

SELECT c.full_name, ct.certificate_name
FROM Citizen c
INNER JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id
INNER JOIN Certificate_Type ct ON ca.certificate_id = ct.certificate_type_id;

SELECT c.full_name, po.office_name
FROM Citizen c
INNER JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id
INNER JOIN Panchayat_Office po ON ca.office_id = po.office_id;

SELECT ca.application_id, c.full_name, ca.application_status
FROM Citizen c
INNER JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id;

SELECT c.full_name, ct.certificate_name, ca.application_date
FROM Citizen c
INNER JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id
INNER JOIN Certificate_Type ct ON ca.certificate_id = ct.certificate_type_id;

SELECT c.full_name, ct.certificate_name, po.office_name, ca.application_status
FROM Certificate_Application ca
INNER JOIN Citizen c ON ca.citizen_id = c.citizen_id
INNER JOIN Certificate_Type ct ON ca.certificate_id = ct.certificate_type_id
INNER JOIN Panchayat_Office po ON ca.office_id = po.office_id;

SELECT c.full_name, po.office_name
FROM Citizen c
INNER JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id
INNER JOIN Certificate_Type ct ON ca.certificate_id = ct.certificate_type_id
INNER JOIN Panchayat_Office po ON ca.office_id = po.office_id
WHERE ct.certificate_name = 'Income Certificate';

SELECT c.full_name, ca.application_id, ca.application_status
FROM Citizen c
INNER JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id
INNER JOIN Panchayat_Office po ON ca.office_id = po.office_id
WHERE po.office_name = 'Nuzvid Panchayat Office';

SELECT ca.application_id, ct.description, ca.application_status
FROM Certificate_Application ca
INNER JOIN Certificate_Type ct ON ca.certificate_id = ct.certificate_type_id;

SELECT c.full_name, c.village_name, ct.certificate_name, po.office_name, ca.application_date
FROM Citizen c
INNER JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id
INNER JOIN Certificate_Type ct ON ca.certificate_id = ct.certificate_type_id
INNER JOIN Panchayat_Office po ON ca.office_id = po.office_id;

SELECT c.citizen_id, c.full_name, c.village_name, ct.certificate_name, ct.application_fee,
       po.office_name, ca.application_id, ca.application_date, ca.application_status, ca.fee_paid
FROM Citizen c
INNER JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id
INNER JOIN Certificate_Type ct ON ca.certificate_id = ct.certificate_type_id
INNER JOIN Panchayat_Office po ON ca.office_id = po.office_id;

SELECT c.full_name, ca.application_id, ca.application_status
FROM Citizen c
LEFT JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id;

SELECT ct.certificate_name, ca.application_id
FROM Certificate_Application ca
RIGHT JOIN Certificate_Type ct ON ca.certificate_id = ct.certificate_type_id;

SELECT c.full_name, ca.application_id
FROM Citizen c
LEFT JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id
UNION
SELECT c.full_name, ca.application_id
FROM Citizen c
RIGHT JOIN Certificate_Application ca ON c.citizen_id = ca.citizen_id;

SELECT c.full_name, ct.certificate_name
FROM Citizen c
CROSS JOIN Certificate_Type ct;

SELECT A.full_name AS citizen_1, B.full_name AS citizen_2, A.village_name
FROM Citizen A
INNER JOIN Citizen B ON A.village_name = B.village_name
WHERE A.citizen_id < B.citizen_id;