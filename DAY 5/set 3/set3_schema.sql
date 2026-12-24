CREATE DATABASE HospitalDB;
GO
USE HospitalDB;
GO
CREATE TABLE Department (
    dept_id   INT IDENTITY(1,1) PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Doctor (
    doctor_id   INT IDENTITY(1,1) PRIMARY KEY,
    doctor_name VARCHAR(60) NOT NULL,
    dept_id     INT NOT NULL REFERENCES Department(dept_id)
);
CREATE TABLE Patient (
    patient_id   INT IDENTITY(1,1) PRIMARY KEY,
    patient_name VARCHAR(60) NOT NULL,
    address      VARCHAR(150) NOT NULL,
    phone        VARCHAR(15) NOT NULL UNIQUE
);
CREATE TABLE Visit (
    visit_id   INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES Patient(patient_id),
    doctor_id  INT NOT NULL REFERENCES Doctor(doctor_id),
    visit_date DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    diagnosis  VARCHAR(100) NULL,
    status     VARCHAR(10) NOT NULL CONSTRAINT DF_Visit_Status DEFAULT 'Open',
    CONSTRAINT CK_Visit_Date CHECK (visit_date >= '2000-01-01' AND visit_date <= CAST(GETDATE() AS DATE)),
    CONSTRAINT CK_Visit_Status CHECK (status IN ('Open','Closed','Cancelled'))
);
CREATE TABLE Prescription (
    prescription_id INT IDENTITY(1,1) PRIMARY KEY,
    visit_id        INT NOT NULL REFERENCES Visit(visit_id) ON DELETE CASCADE,
    medicine        VARCHAR(60) NOT NULL,
    dosage          VARCHAR(50) NOT NULL
);
CREATE TABLE Billing (
    bill_id        INT IDENTITY(1,1) PRIMARY KEY,
    visit_id       INT NOT NULL UNIQUE REFERENCES Visit(visit_id) ON DELETE CASCADE,
    bill_amount    DECIMAL(10,2) NOT NULL CONSTRAINT CK_Bill_Amount CHECK (bill_amount >= 0),
    payment_status VARCHAR(10) NOT NULL DEFAULT 'Unpaid' CHECK (payment_status IN ('Unpaid','Paid'))
);
GO
