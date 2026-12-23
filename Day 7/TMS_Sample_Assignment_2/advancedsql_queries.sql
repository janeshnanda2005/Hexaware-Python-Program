USE TMS_Data;


select
    l.id as learner_id,
    l.learner_name,
    c.course_name,
    c.Fee
from Learner l
inner join Enrollment e
    on l.id = e.id
inner join Batch b
    on e.batch_id = b.batch_id
inner join Course c
    on b.course_id = c.course_id
where c.Fee = (
    select max(c2.Fee)
    from Course c2
    where c2.course_id in (
        select b2.course_id
        from Batch b2
    )
);


with learner_attendance as (
    select
        l.id,
        l.learner_name,
        count(distinct case
            when a.attendance_status = 'Present'
            then a.attendance_id
        end) as total_present
    from Learner l
    inner join Enrollment e
        on l.id = e.id
    left join Attendance a
        on a.id = l.id
        and a.batch_id = e.batch_id
    group by
        l.id,
        l.learner_name
)
select
    learner_name,
    total_present
from learner_attendance
where total_present > (
    select avg(cast(total_present as decimal(10,2)))
    from learner_attendance
);


with trainer_workload as (
    select
        t.trainer_id,
        t.trainer_name,
        count(distinct b.batch_id) as total_batches
    from Trainer t
    left join Batch b
        on t.trainer_id = b.trainer_id
    group by
        t.trainer_id,
        t.trainer_name
)
select
    trainer_id,
    trainer_name,
    total_batches
from trainer_workload
where total_batches > (
    select avg(cast(total_batches as decimal(10,2)))
    from trainer_workload
);


select
    c.course_id,
    c.course_name,
    count(distinct b.batch_id) as total_batches,
    count(distinct e.enrollment_id) as total_enrollments
from Course c
left join Batch b
    on c.course_id = b.course_id
left join Enrollment e
    on b.batch_id = e.batch_id
group by
    c.course_id,
    c.course_name;



select
    l.id,
    l.learner_name
from Learner l
where not exists (
    select 1
    from Attendance a
    where a.id = l.id
      and a.attendance_status = 'Present'
      and a.attendance_date >= dateadd(day, -30, getdate())
);


with trainer_performance as (
    select
        t.trainer_id,
        t.trainer_name,
        count(distinct b.batch_id) as total_batches,
        count(distinct e.id) as total_learners,
        avg(cast(a.obtained_marks as decimal(10,2)))
            as average_marks
    from Trainer t
    left join Batch b
        on t.trainer_id = b.trainer_id
    left join Enrollment e
        on b.batch_id = e.batch_id
    left join Assesment_Score a
        on e.id = a.id
        and b.course_id = a.course_id
    group by
        t.trainer_id,
        t.trainer_name
)
select *
from trainer_performance
order by average_marks desc;
