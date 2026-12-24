use TMS_Data

CREATE VIEW learner_details AS 
SELECT learner_name, email, city 
FROM Learner;

GO

SELECT * FROM learner_details;


create view learner_cols as
select l.learner_name,c.course_name,b.batch_name,e.enrollment_date from Learner l
join Enrollment e on l.id = e.id join Course c on e.id = c.id join batch b on e.batch_id = b.batch_id

go 

select * from learner_cols;

create view learner_batch as 
select l.learner_name,b.batch_name,c.course_name from Learner l join
Batch b on l.batch_id = b.batch_id inner join Course c on b.course_id = c.course_id
group by l.learner_name,b.batch_name,c.course_name;

go

select * from learner_batch;

CREATE VIEW vw_pune_learners AS
SELECT id, learner_name, city 
FROM Learner 
WHERE city = 'pune' 
WITH CHECK OPTION;
GO

SELECT * FROM vw_pune_learners;

CREATE VIEW vw_course_details AS
SELECT id, course_name, course_duration, Fee 
FROM Course;

GO

SELECT * FROM vw_course_details;


create view vw_trainer_batches as
select t.trainer_name,b.batch_name from Trainer t join Batch b on t.batch_id = b.batch_id

go

select * from vw_trainer_batches;

create view vw_learner_enrollment as

create view learner_enrollment as 
select l.learner_name,b.batch_name,c.course_name from Learner l join
Batch b on l.batch_id = b.batch_id inner join Course c on b.course_id = c.course_id
group by l.learner_name,b.batch_name,c.course_name;

go

select * from learner_enrollment;

create or alter view learner_enrollment as
select l.learner_name,b.batch_id,b.batch_name,c.course_name from Learner l join
Batch b on l.batch_id = b.batch_id inner join Course c on b.course_id = c.course_id
group by l.learner_name,b.batch_name,c.course_name,b.batch_id;

go

select * from learner_enrollment;

