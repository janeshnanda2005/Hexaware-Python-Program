CREATE DATABASE BankBranchDB;
GO
USE BankBranchDB;
GO
CREATE TABLE Branch (
    branch_id   INT IDENTITY(1,1) PRIMARY KEY,
    branch_name VARCHAR(50) NOT NULL UNIQUE,
    city        VARCHAR(50) NOT NULL
);
CREATE TABLE RelationshipManager (
    manager_id   INT IDENTITY(1,1) PRIMARY KEY,
    emp_code     VARCHAR(10) NOT NULL UNIQUE,
    manager_name VARCHAR(60) NOT NULL,
    branch_id    INT NOT NULL REFERENCES Branch(branch_id)
);
CREATE TABLE Customer (
    customer_id   INT IDENTITY(1,1) PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    address       VARCHAR(150) NOT NULL,
    phone         VARCHAR(15) NOT NULL UNIQUE
);
CREATE TABLE Account (
    account_id     INT IDENTITY(1,1) PRIMARY KEY,
    account_number CHAR(10) NOT NULL UNIQUE,
    account_type   VARCHAR(10) NOT NULL CHECK (account_type IN ('Savings','Current','Loan')),
    balance        DECIMAL(14,2) NOT NULL DEFAULT 0,
    opened_date    DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    manager_id     INT NOT NULL REFERENCES RelationshipManager(manager_id),
    CONSTRAINT CK_Savings_Balance CHECK (account_type <> 'Savings' OR balance >= 0)
);
CREATE TABLE AccountHolder (
    account_id  INT NOT NULL REFERENCES Account(account_id) ON DELETE CASCADE,
    customer_id INT NOT NULL REFERENCES Customer(customer_id),
    PRIMARY KEY (account_id, customer_id)
);
CREATE TABLE AccountTransaction (
    txn_id      INT IDENTITY(1,1) PRIMARY KEY,
    account_id  INT NOT NULL REFERENCES Account(account_id) ON DELETE CASCADE,
    txn_date    DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    description VARCHAR(100) NOT NULL
);
GO
