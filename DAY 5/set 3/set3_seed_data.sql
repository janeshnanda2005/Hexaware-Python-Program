USE HospitalDB;
GO
INSERT INTO Department (dept_name) VALUES ('Cardiology'), ('Orthopaedics'), ('General Medicine');

INSERT INTO Doctor (doctor_name, dept_id) VALUES
('Dr. Anil Varma',1), ('Dr. Sara Thomas',1), ('Dr. Vikram Shah',2), ('Dr. Lakshmi N',3);

INSERT INTO Patient (patient_name, address, phone) VALUES
('Ravi Shankar','3 Gandhi St, Chennai','9100000001'),
('Fatima Begum','19 Hill Rd, Chennai','9100000002'),
('John Peter','45 Church St, Madurai','9100000003'),
('Anitha R','8 Lake Rd, Coimbatore','9100000004'),
('Suresh Babu','27 Fort Rd, Trichy','9100000005');

-- status is omitted, so it defaults to 'Open'
INSERT INTO Visit (patient_id, doctor_id, visit_date, diagnosis) VALUES
(1,1,'2026-09-03','Hypertension'),
(2,3,'2026-09-10','Fracture'),
(3,4,'2026-09-22','Viral fever'),
(4,2,'2026-10-05','Arrhythmia'),
(5,4,'2026-10-18','Diabetes'),
(1,1,'2026-11-02','Hypertension'),
(2,4,'2026-11-20','Viral fever');

INSERT INTO Prescription (visit_id, medicine, dosage) VALUES
(1,'Amlodipine','5 mg once daily'), (2,'Ibuprofen','400 mg twice daily'),
(2,'Calcium','500 mg once daily'),  (3,'Paracetamol','500 mg as advised'),
(5,'Metformin','500 mg twice daily');

INSERT INTO Billing (visit_id, bill_amount) VALUES
(1,1500), (2,6200), (3,600), (4,2500), (5,900), (6,1200);
GO
-- Task 4: update and delete
UPDATE Visit SET status = 'Closed' WHERE visit_id IN (1,2,3);
UPDATE Billing SET payment_status = 'Paid' WHERE visit_id IN (1,3);
UPDATE Visit SET status = 'Cancelled' WHERE visit_id = 7;
DELETE FROM Visit WHERE status = 'Cancelled';

-- Patients who visited in September 2026
SELECT p.patient_name, v.visit_date, v.diagnosis
FROM Patient p JOIN Visit v ON v.patient_id = p.patient_id
WHERE v.visit_date >= '2026-09-01' AND v.visit_date < '2026-10-01';

-- Doctors of a department
SELECT d.doctor_name, dp.dept_name
FROM Doctor d JOIN Department dp ON dp.dept_id = d.dept_id
WHERE dp.dept_name LIKE 'Cardio%';

-- Constraint tests (each should FAIL)
INSERT INTO Visit (patient_id, doctor_id, visit_date) VALUES (1,1,'2099-01-01');
GO
UPDATE Billing SET bill_amount = -10 WHERE visit_id = 1;
GO
