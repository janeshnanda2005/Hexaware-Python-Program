USE BankBranchDB;
GO
INSERT INTO Branch (branch_name, city) VALUES
('Anna Nagar','Chennai'), ('T Nagar','Chennai'), ('Whitefield','Bengaluru');

INSERT INTO RelationshipManager (emp_code, manager_name, branch_id) VALUES
('RM001','Priya Raman',1), ('RM002','Karthik S',2), ('RM003','Neha Rao',3);

INSERT INTO Customer (customer_name, address, phone) VALUES
('Arun Kumar','12 Lake View Rd, Chennai','9000000001'),
('Divya Menon','4 Park St, Chennai','9000000002'),
('Imran Ali','88 MG Road, Bengaluru','9000000003'),
('Sneha Iyer','23 Temple St, Chennai','9000000004'),
('Rahul Das','7 ITPL Main Rd, Bengaluru','9000000005'),
('Meena Joseph','51 Beach Rd, Chennai','9000000006');

INSERT INTO Account (account_number, account_type, balance, opened_date, manager_id) VALUES
('AC00000001','Savings', 85000,'2026-07-15',1),
('AC00000002','Current',120000,'2026-08-02',2),
('AC00000003','Savings', 15000,'2026-09-20',3),
('AC00000004','Savings', 60000,'2026-03-11',1),
('AC00000005','Current', -5000,'2026-09-05',3),
('AC00000006','Loan',   250000,'2026-07-01',2),
('AC00000007','Savings', 99000,'2026-10-05',1),
('AC00000008','Savings',     0,'2025-12-30',2);

INSERT INTO AccountHolder (account_id, customer_id) VALUES
(1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,2), (8,1), (1,4);  -- account 1 is joint

INSERT INTO AccountTransaction (account_id, txn_date, description) VALUES
(1,'2026-09-01','Cash deposit 5000'),
(2,'2026-09-03','NEFT received 20000'),
(3,'2026-09-25','ATM withdrawal 2000'),
(8,'2026-01-10','Balance withdrawn');
GO
-- Task 4: update and delete
UPDATE Account SET balance = balance + 5000 WHERE account_number = 'AC00000003';
UPDATE Customer SET address = '15 New Colony, Chennai' WHERE customer_id = 1;
DELETE FROM Account WHERE account_number = 'AC00000008' AND balance = 0;  -- child rows cascade

-- Accounts opened in the last calendar quarter with balance above a threshold
DECLARE @today DATE = '2026-10-14';  -- assignment date; use GETDATE() for live data
DECLARE @qStart DATE = DATEADD(QUARTER, DATEDIFF(QUARTER, 0, @today) - 1, 0);
DECLARE @qEnd   DATE = DATEADD(DAY, -1, DATEADD(QUARTER, DATEDIFF(QUARTER, 0, @today), 0));
DECLARE @threshold DECIMAL(14,2) = 50000;

SELECT account_number, account_type, balance, opened_date
FROM Account
WHERE opened_date BETWEEN @qStart AND @qEnd
  AND balance > @threshold
  AND account_type IN ('Savings','Current','Loan');   -- expect accounts 1, 2, 6

SELECT account_number, account_type, balance
FROM Account
WHERE (account_type = 'Savings' OR account_type = 'Current')
  AND opened_date BETWEEN @qStart AND @qEnd
  AND balance > @threshold;                           -- expect accounts 1, 2

-- Constraint test (should FAIL)
UPDATE Account SET balance = -100 WHERE account_number = 'AC00000001';
GO
