use TMs_Data;


select l.learner_name,e.enrollment_id,e.enrollment_date from Learner l inner join Enrollment e on e.id = l.id;

select c.course_name,count(e.enrollment_id) from Course c inner join Enrollment e on e.id = c.id group by c.course_name;

select b.batch_name,t.trainer_name from Batch b,Trainer t where b.batch_id = t.batch_id;

select b1.batch_name as First_Batch,b2.batch_name as Second_Batch from Batch b1 join Batch b2 on b1.course_id = b2.course_id AND b1.batch_id < b2.batch_id;

select * from Course where Fee > (select avg(Fee) from Course);



select l.id,l.learner_name from Learner l where l.id in (select e.id from Enrollment e where e.id = l.id);

select l.id,l.learner_name from Learner l where not exists(select 1 from Enrollment e where e.id = l.id);

select * from Course where Fee = (select max(Fee) from Course);

select l.learner_name,a.obtained_marks from Learner l inner join Assesment_Score a  on a.id = l.id where a.obtained_marks > (select avg(a.obtained_marks) from Assesment_Score);