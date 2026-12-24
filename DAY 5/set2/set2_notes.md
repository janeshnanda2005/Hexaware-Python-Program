# Set 2: Bank Branch Accounts and Customer Activity

Run order: set2_schema.sql → set2_seed_data.sql → set2_drop_truncate_delete.sql (SSMS), then `mongosh set2_collections.js`.

## Assumptions
- An account can be joint (more than one customer).
- A relationship manager works at one branch; an account's branch is its manager's branch.
- An "opened date" column is added, because task 4 needs it.

## Task 1: Normalisation
Original sheet: (customer, address, account_no, account_type, branch, manager, balance, last_txn_text)

| Step | Problem | Fix |
|---|---|---|
| 1NF | Joint holders and transaction text put several facts in one cell | One value per cell; key becomes (account_no, customer) |
| 2NF | address depends only on customer; type and balance only on account_no | Customer, Account, AccountHolder |
| 3NF | account_no → manager → branch (transitive) | RelationshipManager, Branch |
| BCNF | Every determinant is now a candidate key | AccountTransaction holds the transaction history |

| Table | Primary key | Other candidate key | Foreign keys |
|---|---|---|---|
| Branch | branch_id | branch_name | none |
| RelationshipManager | manager_id | emp_code | branch_id |
| Customer | customer_id | phone | none |
| Account | account_id | account_number | manager_id |
| AccountHolder | **(account_id, customer_id)**, composite | none | both columns |
| AccountTransaction | txn_id | none | account_id |

## ER diagram
```mermaid
erDiagram
    Branch ||--o{ RelationshipManager : employs
    RelationshipManager ||--o{ Account : manages
    Account ||--|{ AccountHolder : has
    Customer ||--o{ AccountHolder : holds
    Account ||--o{ AccountTransaction : records
```

## Task 2: Cascading rules
| Relationship | Rule | Reason |
|---|---|---|
| Account → AccountHolder | ON DELETE CASCADE | A holder link means nothing without its account |
| Account → AccountTransaction | ON DELETE CASCADE | Practice choice; a real bank would close accounts, not delete them |
| Customer → AccountHolder | NO ACTION | Stops deletion of a customer who still holds accounts |
| Manager → Account | NO ACTION | Accounts must be reassigned first |
| Branch → Manager | NO ACTION | Managers must be moved first |

## Task 3: DELETE vs TRUNCATE vs DROP (expected results)
| Command | Removes | WHERE | Identity after commit | Rollback inside a transaction |
|---|---|---|---|---|
| DELETE | Rows | Yes | Continues (next is 4) | Yes |
| TRUNCATE | All rows | No | Resets to seed (next is 1) | Yes |
| DROP | Table and data | No | Gone with the table | Yes |

TRUNCATE is not allowed on a table referenced by a foreign key.

## Task 5: Why activity logs suit MongoDB
- Each event type has different fields (device, amount, page), with no need for many NULL columns.
- Logs are write-heavy, rarely updated and read by customer and time.
- A capped collection removes the oldest entries automatically. SQL Server would need a purge job.
- Balances and transactions stay in SQL Server, which holds the official records.
- A capped collection keeps only recent data. Use a normal or time series collection if logs must be retained for audit.
