
/* Back up the database first. */
 
-- STEP 1: list current primary and foreign keys
SELECT OBJECT_NAME(k.parent_object_id) AS table_name, k.name AS key_name, k.type_desc,
       COL_NAME(ic.object_id, ic.column_id) AS column_name, NULL AS references_table
FROM sys.key_constraints AS k
JOIN sys.index_columns AS ic
  ON ic.object_id = k.parent_object_id AND ic.index_id = k.unique_index_id
WHERE k.type = 'PK'
UNION ALL
SELECT OBJECT_NAME(f.parent_object_id), f.name, f.type_desc,
       COL_NAME(fc.parent_object_id, fc.parent_column_id), OBJECT_NAME(f.referenced_object_id)
FROM sys.foreign_keys AS f
JOIN sys.foreign_key_columns AS fc ON fc.constraint_object_id = f.object_id
ORDER BY table_name, type_desc;
 
-- STEP 2: drop each WRONG key found above (foreign keys before primary keys)
-- ALTER TABLE dbo.<table_name> DROP CONSTRAINT <key_name>;
 
-- STEP 3: add primary keys. Skip any table that already has the correct one.
-- A failure here means the column has duplicates or NULLs.
ALTER TABLE dbo.Course ALTER COLUMN course_id int NOT NULL;
ALTER TABLE dbo.Trainer ALTER COLUMN trainer_id int NOT NULL;
ALTER TABLE dbo.Batch ALTER COLUMN batch_id int NOT NULL;
ALTER TABLE dbo.Learner ALTER COLUMN id int NOT NULL;
ALTER TABLE dbo.Enrollment ALTER COLUMN enrollment_id int NOT NULL;
ALTER TABLE dbo.Attendance ALTER COLUMN attendance_id int NOT NULL;
ALTER TABLE dbo.Assesment_Score ALTER COLUMN assesment_id int NOT NULL;
GO
ALTER TABLE dbo.Course ADD CONSTRAINT PK_Course PRIMARY KEY (course_id);
ALTER TABLE dbo.Trainer ADD CONSTRAINT PK_Trainer PRIMARY KEY (trainer_id);
ALTER TABLE dbo.Batch ADD CONSTRAINT PK_Batch PRIMARY KEY (batch_id);
ALTER TABLE dbo.Learner ADD CONSTRAINT PK_Learner PRIMARY KEY (id);
ALTER TABLE dbo.Enrollment ADD CONSTRAINT PK_Enrollment PRIMARY KEY (enrollment_id);
ALTER TABLE dbo.Attendance ADD CONSTRAINT PK_Attendance PRIMARY KEY (attendance_id);
ALTER TABLE dbo.Assesment_Score ADD CONSTRAINT PK_Assesment_Score PRIMARY KEY (assesment_id);
GO
 
-- STEP 4: add foreign keys. A failure here means there are orphan rows.
ALTER TABLE dbo.Batch ADD CONSTRAINT FK_Batch_Course FOREIGN KEY (course_id) REFERENCES dbo.Course(course_id);
ALTER TABLE dbo.Batch ADD CONSTRAINT FK_Batch_Trainer FOREIGN KEY (trainer_id) REFERENCES dbo.Trainer(trainer_id);
ALTER TABLE dbo.Enrollment ADD CONSTRAINT FK_Enrollment_Learner FOREIGN KEY (id) REFERENCES dbo.Learner(id);
ALTER TABLE dbo.Enrollment ADD CONSTRAINT FK_Enrollment_Batch FOREIGN KEY (batch_id) REFERENCES dbo.Batch(batch_id);
ALTER TABLE dbo.Attendance ADD CONSTRAINT FK_Attendance_Learner FOREIGN KEY (id) REFERENCES dbo.Learner(id);
ALTER TABLE dbo.Attendance ADD CONSTRAINT FK_Attendance_Batch FOREIGN KEY (batch_id) REFERENCES dbo.Batch(batch_id);
ALTER TABLE dbo.Assesment_Score ADD CONSTRAINT FK_Score_Learner FOREIGN KEY (id) REFERENCES dbo.Learner(id);
ALTER TABLE dbo.Assesment_Score ADD CONSTRAINT FK_Score_Course FOREIGN KEY (course_id) REFERENCES dbo.Course(course_id);

ALTER TABLE dbo.Batch DROP CONSTRAINT IF EXISTS FK_Batch_Course, FK_Batch_Trainer;
ALTER TABLE dbo.Enrollment DROP CONSTRAINT IF EXISTS FK_Enrollment_Learner, FK_Enrollment_Batch;
ALTER TABLE dbo.Attendance DROP CONSTRAINT IF EXISTS FK_Attendance_Learner, FK_Attendance_Batch;
ALTER TABLE dbo.Assesment_Score DROP CONSTRAINT IF EXISTS FK_Score_Learner, FK_Score_Course;

-- Wrong key: a course shouldn't point to a learner
ALTER TABLE dbo.Course DROP CONSTRAINT IF EXISTS fk_id_name;


select * from dbo.Enrollment;