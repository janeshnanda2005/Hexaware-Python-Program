
USE TMS_Data;
GO

-- 1. Learner Progress View
CREATE OR ALTER VIEW vw_learner_progress
AS
SELECT
    l.id,
    l.learner_name,
    c.course_name,
    COUNT(a.assesment_id) AS total_assessments,
    AVG(CAST(a.obtained_marks AS DECIMAL(10,2))) AS average_score
FROM Learner l
JOIN Enrollment e
    ON l.id = e.id
JOIN Course c
    ON e.id = c.id
LEFT JOIN Assesment_Score a
    ON e.id = a.id
GROUP BY
    l.id,
    l.learner_name,
    c.course_name;
GO

SELECT * FROM vw_learner_progress;
GO


-- 2. Course Utilization View
CREATE OR ALTER VIEW vw_course_utilization
AS
SELECT
    c.course_id,
    c.course_name,
    COUNT(DISTINCT b.batch_id) AS total_batches,
    COUNT(e.id) AS total_enrollments
FROM Course c
LEFT JOIN Batch b
    ON c.course_id = b.course_id
LEFT JOIN Enrollment e
    ON b.batch_id = e.batch_id
GROUP BY
    c.course_id,
    c.course_name;
GO

SELECT * FROM vw_course_utilization;
GO


-- 3. Trainer Load View
CREATE OR ALTER VIEW vw_trainer_load
AS
SELECT
    t.trainer_id,
    t.trainer_name,
    COUNT(DISTINCT b.batch_id) AS total_batches,
    COUNT(e.id) AS total_learners
FROM Trainer t
LEFT JOIN Batch b
    ON t.trainer_id = b.trainer_id
LEFT JOIN Enrollment e
    ON b.batch_id = e.batch_id
GROUP BY
    t.trainer_id,
    t.trainer_name;
GO

SELECT * FROM vw_trainer_load;
GO


create or alter procedure sp_get_all as begin

select * from Learner;

end;

exec sp_get_all;


create or alter procedure get_all as begin

select l.learner_name,l.id,b.batch_id,b.batch_name from Learner l
join Batch b on l.batch_id =b.batch_id;

end;

exec get_all;

create or alter procedure get_courses_for as begin

select * from Course;

end;

exec get_courses_for;

create or alter procedure get_ass_for as begin

select * from Assesment_Score;

end;

exec get_ass_for;


--input parameters
----- input parameters
 
CREATE PROCEDURE dbo.sp_get_learner_by_id
    @Learner_ID INT
AS
BEGIN
    SELECT *
    FROM Learner
    WHERE id = @Learner_ID;
END;
GO

EXEC dbo.sp_get_learner_by_id @Learner_ID = 1;
 
---- output parameters

CREATE OR ALTER PROCEDURE sp_get_learner_count

    @Total INT OUTPUT

AS

BEGIN

    SELECT @Total = COUNT(*)

    FROM Learner;

END;

GO
 
Execute:
 
DECLARE @Count INT;
 
EXEC sp_get_learner_count

    @Total = @Count OUTPUT;
 
SELECT @Count AS Total_Learners;

 SELECT name, type_desc, SCHEMA_NAME(schema_id) AS schema_name
FROM sys.objects
WHERE name = 'sp_get_learner_by_id';

declare @total int
select @total = count(*) from Learner;

if @total > 4
begin
print 'sufficient Learner Records'
end
else
begin
print 'More Learner record'
end;
print @total


select learner_name,age,case when age < 18 then 'Minor' 
when age between 18 and 30 then 'Young Adult'
else 'Adult' end as Age_Category from Learner;

--- variable and while looping

declare @counter int =1;
while @counter <= 10
begin
print @counter*2;
set @counter = @counter + 1
end;

begin try
declare @Number int = 10
declare @result int;

set @result = @number/0;
end try
begin catch
print 'An Error Occured';
print Error_Message();
end catch;

--Error_number()
--Error_Line()
--Error_procedure()

throw 50001 ,'valid enrollment Request',1

declare @Tot int = 1;
if @total <= 10
begin;
    Throw 50001,'valid enrollment request',1;
end;

create or alter procedure dbo.sp_generate_batch as
begin

select c.course_name,t.trainer_name,count(e.id) as total_learners

from Course c 

inner join Trainer t  on c.course_id = t.course_id
inner join Enrollment e on t.batch_id = e.batch_id

group by c.course_name,t.trainer_name;

end

go

exec dbo.sp_generate_batch;

select * from Enrollment;
select * from Learner;
select * from Batch;


CREATE TABLE Counselling_Followup

(

    Followup_ID INT IDENTITY(1,1) PRIMARY KEY,

    enrollment_id INT NOT NULL,

    id INT NOT NULL,

    batch_id INT NOT NULL,

    Attendance_Percentage DECIMAL(5,2),

    Followup_Date DATETIME DEFAULT GETDATE(),

    Followup_Status VARCHAR(30) DEFAULT 'Pending',
 
    FOREIGN KEY (enrollment_id)

        REFERENCES Enrollment(enrollment_id),
 
    FOREIGN KEY (id)

        REFERENCES Learner(id),
 
    FOREIGN KEY (batch_id)

        REFERENCES Batch(batch_id)

);


--INSERT INTO Counselling_Followup
--(
--    enrollment_id,
--    id,
--    batch_id,
--    Attendance_Percentage,
--    Followup_Status
--)
--VALUES
--(501, 1, 401, 65.50, 'Pending'),
--(502, 2, 402, 72.00, 'Completed'),
--(503, 3, 403, 58.50, 'Pending'),
--(504, 4, 403, 85.00, 'Completed'),
--(505, 1, 404, 90.00, 'Completed'),
--(506, 2, 402, 68.00, 'Pending'),
--(507, 3, 401, 75.50, 'Pending'),
--(508, 4, 402, 82.00, 'Completed');

Truncate table Counselling_Followup;


-- Step 1: Calculate attendance percentage
WITH AttendanceSummary AS
(
    SELECT
        E.enrollment_id,
        E.id,
        E.batch_id,

        COUNT(A.Attendance_ID) AS Total_Sessions,

        SUM(
            CASE
                WHEN LOWER(LTRIM(RTRIM(A.Attendance_Status))) = 'present'
                THEN 1
                ELSE 0
            END
        ) AS Present_Sessions

    FROM Enrollment E

    INNER JOIN Attendance A
        ON E.id = A.id

    GROUP BY
        E.enrollment_id,
        E.id,
        E.batch_id
),

-- Step 2: Identify learners below 75%
LowAttendance AS
(
    SELECT
        enrollment_id,
        id,
        batch_id,
        Total_Sessions,
        Present_Sessions,

        CAST(
            (Present_Sessions * 100.0) / Total_Sessions
            AS DECIMAL(5,2)
        ) AS Attendance_Percentage

    FROM AttendanceSummary

    WHERE
        (Present_Sessions * 100.0) / Total_Sessions < 75
)

-- Step 3: Insert counselling records
INSERT INTO Counselling_Followup
(
    enrollment_id,
    id,
    batch_id,
    Attendance_Percentage,
    Followup_Status
)
SELECT
    LA.enrollment_id,
    LA.id,
    LA.batch_id,
    LA.Attendance_Percentage,
    'Pending'

FROM LowAttendance LA

WHERE NOT EXISTS
(
    SELECT 1
    FROM Counselling_Followup CF
    WHERE CF.enrollment_id = LA.enrollment_id
);

-- Step 4: Display counselling report
SELECT
    CF.Followup_ID,
    L.learner_name,
    CF.enrollment_id,
    CF.batch_id,
    CF.Attendance_Percentage,
    CF.Followup_Date,
    CF.Followup_Status

FROM Counselling_Followup CF

INNER JOIN Learner L
    ON CF.id = L.id

ORDER BY CF.Attendance_Percentage ASC;
GO

 