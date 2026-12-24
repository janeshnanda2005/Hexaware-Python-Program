# Set 3: Hospital Patient Records and Clinical Notes

Run order: set3_schema.sql → set3_seed_data.sql → set3_alter_table.sql (SSMS), then `mongosh set3_collections.js`.

## Three assumptions
1. Each doctor belongs to exactly one department.
2. Each visit has one patient, one doctor and one primary diagnosis, but can have many medicines.
3. Each visit has at most one bill.

## Task 1: Normalisation
Original sheet: (patient, address, doctor, department, visit_date, diagnosis, prescription, bill_amount, notes)

| Step | What was wrong | What was done |
|---|---|---|
| 1NF | prescription held several medicines in one cell | One row per medicine, in Prescription |
| 2NF | With key (visit, medicine), visit details depended on the visit alone | Split Visit from Prescription |
| 3NF | visit → patient → address | Patient table |
| 3NF | visit → doctor → department | Doctor and Department tables |
| Design choice | Billing has its own life cycle (paid or unpaid) | Billing, one-to-one with Visit |
| Design choice | notes vary in structure | Stored in MongoDB, linked by visit_id |

## ER diagram
```mermaid
erDiagram
    Department ||--o{ Doctor : has
    Doctor ||--o{ Visit : attends
    Patient ||--o{ Visit : makes
    Visit ||--o{ Prescription : includes
    Visit ||--o| Billing : billed_as
```

## Task 3: Effect of each change
| Change | Effect |
|---|---|
| Add insurance_id to Patient | Existing rows get NULL; queries that name their columns are unaffected |
| Rename Billing to PatientBill | Data, keys and constraints stay; code using the old name fails. SQL Server uses sp_rename, not ALTER TABLE |
| Drop CK_Visit_Status | Any status value is now accepted; the default 'Open' still applies |
