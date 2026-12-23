use TMS_Data;


select * from Learner where age > (select avg(age) from Learner);

select * from Learner where age in (select age from  Learner);

select learner_name from Learner where (id,batch_id) = (select id,batch_id from Learner where id = 101);

select learner_name from Learner where id in (select id from Learner);

select * from Learner;

select learner_name,id from Learner where id in (select id from Learner where city = 'pune');

select * from Learner where id = (select id from Learner where age>24); --works as htey hasve one valuwe


select * from Learner where id in (select a.id from Attendance a);

select * from Course;

select * from Course where Fee >= ( select avg(Fee) from Course);

select learner_name,age from Learner where age = (select max(age) from Learner);

select * from Assesment_Score where obtained_marks > (select avg(obtained_marks) from Assesment_Score);

select learner_name from Learner where id in (select id from Learner);

select * from Course where course_name in (select course_name from Course);

update Course set Fee = 1250 where course_id = 202;

select * from Enrollment;

ALTER TABLE Course
ADD id INT;

alter table Course add constraint fk_id_name Foreign key(id) REFERENCES Learner(id);


update Course set id = 1 where course_id=201;
update Course set id = 2 where course_id=202;
update Course set id = 3 where course_id=203;
update Course set id = 4 where course_id=204;
--update Course set id = 5 where course_id=205;

select * from Course where Fee > ANY(select Fee from Course);
select * from Course where Fee > ALL(select Fee from Course where course_description='Python Programming');

select l.learner_name from Learner l where l.batch_id = (select e.batch_id from Enrollment e where completion_status='Present',batch_id = );


SELECT 
    table_schema,
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema NOT IN ('information_schema', 'pg_catalog', 'sys')
ORDER BY table_schema, table_name, ordinal_position;