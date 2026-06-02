CREATE TABLE patients (
patient_id INTEGER,
patient_name TEXT,
gender TEXT,
age INTEGER,
disease TEXT,
treatment_cost INTEGER
);

INSERT INTO patients VALUES
(1,'Ramesh','M',45,'Diabetes',5000),
(2,'Sita','F',30,'Hypertension',3000),
(3,'Arjun','M',60,'Diabetes',7000),
(4,'Priya','F',25,'Asthma',2500),
(5,'Kiran','M',50,'Hypertension',4000),
(6,'Anitha','F',40,'Diabetes',6000);

SELECT * FROM patients;

SELECT * FROM patients
WHERE disease='Diabetes';

SELECT * FROM patients
ORDER BY treatment_cost DESC;

SELECT disease,
SUM(treatment_cost) AS total_cost
FROM patients
GROUP BY disease;

SELECT AVG(treatment_cost) AS average_cost
FROM patients;

SELECT *
FROM patients
WHERE treatment_cost >
(
SELECT AVG(treatment_cost)
FROM patients
);
