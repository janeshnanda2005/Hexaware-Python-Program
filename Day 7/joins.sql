
use TMS_Data;

--ALTER TABLE Learner
--ADD batch_id INT;

--alter table Learner add Constraint FK_learner_Batch FOREIGN key (batch_id) REFERENCES Batch(batch_id);

--select * from Learner;
--select * from Batch;

--UPDATE Learner
--SET batch_id = 401
--WHERE id = 1;

--UPDATE Learner
--SET batch_id =402
--WHERE id = 2;

--UPDATE Learner
--SET batch_id = 403
--WHERE id = 3;

--UPDATE Learner
--SET batch_id = 403
--WHERE id = 4;

--UPDATE Learner
--SET batch_id = 403
--WHERE id = 5;


select c.course_name,b.batch_name from Course c inner join Batch b  on b.course_id = c.course_id;

select c.course_name,b.batch_name from Course c left join Batch b  on b.course_id = c.course_id;

SELECT
    c.course_name,
    b.batch_name
FROM Course c
LEFT JOIN Batch b
ON c.course_id = b.course_id;


select l.learner_name,l.age,a.attendance_date from Learner l left join Attendance a on a.id = l.id;


select t.trainer_name,b.batch_id,e.enrollment_id from Trainer t join Batch b on t.batch_id = b.batch_id join Enrollment e on e.batch_id = b.batch_id;



select * from Learner;


select l.learner_name,b.batch_name from Learner l inner join Batch b on b.batch_id = l.batch_id;

select l.learner_name,l.age,a.attendance_date,a.attendance_status from Learner l left join Attendance a on a.id =l.id where a.attendance_status = 'Absent';

select count(*) as TotalLearners from Learner;

select Count(attendance_status) as TotalPresent from Attendance where attendance_status ='Present';

select Count(attendance_status) as TotalAbsent from Attendance where attendance_status ='Absent';

SELECT
    b.batch_name,
    COUNT(DISTINCT l.id) AS TotalLearners,

    SUM(CASE
        WHEN a.attendance_status = 'Present'
        THEN 1 ELSE 0
    END) AS TotalPresent,

    SUM(CASE
        WHEN a.attendance_status = 'Absent'
        THEN 1 ELSE 0
    END) AS TotalAbsent

FROM Learner l

INNER JOIN Batch b
    ON l.batch_id = b.batch_id

LEFT JOIN Attendance a
    ON l.id = a.id

GROUP BY b.batch_name;


select l.id,l.learner_name,e.enrollment_id from Learner l inner join Enrollment e on l.id =e.id;

select * from Enrollment;


--display each enrollemt with fee and course name
select e.enrollment_id,e.id,c.course_name,c.Fee from Enrollment e inner join Course c on e.id =c.id;



--whoch trainer to which batch
select b.batch_id,b.batch_name,t.trainer_name from Batch b inner join Trainer t on t.batch_id = b.batch_id;


--display enrollment id anmd attendate and status
select e.enrollment_id,e.id,a.attendance_date,a.attendance_status from Enrollment e inner join Attendance a on a.batch_id = e.batch_id;






--learner_name,course_name and enrollment_date

--select l.learner_name,c.course_name,e.enrollment_date from Learner l inner join Enrollment e on l.batch_id = e.batch_id 
--inner join Course c on c.batch_id = e.batch_id

select * from Batch;
--insert into Batch values(405,'ML Batch B',202,302);

select b1.batch_name as First_Batch_name,b2.batch_name as Second_batch_name,b1.course_id from Batch b1 join Batch b2 on b1.course_id = b2.course_id where b1.batch_id < b2.batch_id;

--select b1.batch_name as Batch1,b2.batch_name as Batch2

select c1.course_name as First_course,c2.course_name as Second_course,c1.Fee as First_Fee,c2.Fee as Second_Fee from Course c1 join Course c2 on c1.course_id  <> c2.course_id where c1.Fee > c2.Fee;

select course_name,Fee from Course where Fee > (select avg(Fee) from Course);

select course_name,Fee from Course where Fee = (select max(Fee) from Course);

select assesment_id,obtained_marks,id from Assesment_Score where obtained_marks = (select min(obtained_marks) from Assesment_Score);

select id,learner_name from Learner where age > (select avg(age) from Learner);

select id,learner_name from Learner where id in(select id from Enrollment);

select course_id,course_name from Course where course_id not in(select course_id from Batch);

select * from Course;
insert into Course values(207,'Software Engineer',4,'SDE development',2000,7);


select * from Course;
SELECT DISTINCT
    L.id,
    L.learner_name,
    C.course_name
FROM Learner L
JOIN Enrollment E
    ON L.id = E.id
JOIN Course C
    ON E.id = C.id
WHERE C.course_name IN ('Python Programming', 'Java');


alter table Course add id int;

ALTER TABLE Course
ADD CONSTRAINT FK_Course_Learner
FOREIGN KEY (id)
REFERENCES Learner(id);

select * from Course;
select * from Enrollment;

select l.id,l.learner_name,c.course_name from learner l join enrollment e on e.id = l.id inner join Course c on c.id = e.id;

select l.id,l.learner_name from Learner l where Exists(select 1 from Enrollment e where e.id = l.id);

select l.id,l.learner_name from Learner l where not Exists(select 1 from Enrollment e where e.id = l.id);

select course_name from Course c where not exists(select 1 from enrollment e where e.id = c.id);

select  course_name,Fee from Course where Fee > any(select Fee from Course where course_name <> 'Python Programming')

select  course_name,Fee from Course where Fee > 
all(select Fee from Course where course_id <> 
(select course_id from Course where course_name='Python Programmin'));

select  course_name,Fee from Course where Fee > any(select Fee from Course where course_name <> 'Python Programming');

select id,learner_name from Learner where id in (select id from Enrollment where course_id in(select course_id from Course where fee > (select max(fee) from course)));

select t.trainer_name,count(b.batch_name) as batch_count from Trainer t join Batch b on t.trainer_id = b.trainer_id group by t.trainer_id,t.trainer_name having count(b.batch_id) > (select avg(cast(batch_count as Float)) from (select count(batch_id) as batch_count from Batch Group by trainer_id) as a);

select l.id,l.learner_name from Learner l where exists (select 1 from Enrollment E where E.id = l.id);


 -- answers

 select l.id,l.learner_name from Learner l join Assesment_Score a on l.id = a.id Group by l.id,l.learner_name having avg(a.obtained_marks) > (select avg(obtained_marks) from Assesment_Score);

 SELECT
    C.course_id,
    C.course_name,
    COUNT(E.enrollment_id) AS enrollment_count
FROM Course C
JOIN Enrollment E
    ON C.course_id = E.course_id
GROUP BY C.course_id, C.course_name
HAVING COUNT(E.enrollment_id) > (
    SELECT AVG(CAST(enrollment_count AS FLOAT))
    FROM (
        SELECT COUNT(*) AS enrollment_count
        FROM Enrollment
        GROUP BY course_id
    ) AS A
);


SELECT
    L.id,
    L.learner_name,
    COUNT(A.id) AS attendance_count
FROM Learner L
JOIN Attendance A
    ON L.id = A.id
GROUP BY L.id, L.learner_name
HAVING COUNT(A.id) > (
    SELECT AVG(CAST(attendance_count AS FLOAT))
    FROM (
        SELECT COUNT(*) AS attendance_count
        FROM Attendance
        GROUP BY id
    ) AS X
);