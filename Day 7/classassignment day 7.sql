use TMS_Data;

select l.learner_name,l.id,e.enrollment_id,e.enrollment_date from Learner l inner join Enrollment e on e.id = l.id;

select c.course_name,c.Fee,e.enrollment_id from Course c inner join Enrollment e on c.id = e.id;

select b.batch_name,t.trainer_name from Batch b inner join Trainer t on b.batch_id = t.batch_id;
select l.learner_name,c.course_name,t.trainer_name from Learner l inner join Course c on c.id = l.id inner join Trainer t on t.batch_id = l.batch_id;

select b1.batch_name as First_batch,b2.batch_name as Second_batch from Batch b1 join Batch b2 on b1.course_id =b2.course_id where b1.batch_id < b2.batch_id;

select b1.batch_name as First_batch,b2.batch_name as Second_batch from Batch b1 join Batch b2 on b1.trainer_id =b2.trainer_id where b1.batch_id < b2.batch_id;


select * FROM Course where Fee > (select avg(Fee) from Course);
select * FROM Learner where age > (select avg(age) from Learner);

select * from  Learner where id IN (select id from Enrollment);

select c.course_name from Course c where not exists(select 1 from Enrollment e where e.id = c.id);
select * from Course where Fee > any(select Fee from Course);

select * from Course where Fee >= ALL(select Fee from Course);

select * from Course;

--select * from Learner l where l.id in (select e.id
--from Enrollment e where e.id in (select c.id from Course c where 
--c.Fee = (select max(Fee) from Course)));


SELECT *
FROM Learner L
WHERE L.id IN (
    SELECT E.id
    FROM Enrollment E
    WHERE E.id IN (
        SELECT C.id
        FROM Course C
        WHERE C.Fee = (
            SELECT MAX(Fee)
            FROM Course
        )
    )
);


SELECT
    L.id,
    L.learner_name,
    A.obtained_marks
FROM Learner L
JOIN Assesment_Score A
    ON L.id = A.id
WHERE A.obtained_marks > (
    SELECT AVG(obtained_marks)
    FROM Assesment_Score
);

SELECT
    T.trainer_id,
    T.trainer_name,
    COUNT(B.batch_id) AS batch_count
FROM Trainer T
LEFT JOIN Batch B
    ON T.trainer_id = B.trainer_id
GROUP BY T.trainer_id, T.trainer_name
HAVING COUNT(B.batch_id) > (
    SELECT AVG(CAST(batch_count AS FLOAT))
    FROM (
        SELECT COUNT(batch_id) AS batch_count
        FROM Batch
        GROUP BY trainer_id
    ) AS X
);

select * from Learner l where not exists(select 1 from Attendance a where l.id = a.id);