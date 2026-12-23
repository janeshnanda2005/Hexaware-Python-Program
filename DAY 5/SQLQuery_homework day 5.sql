select * from course;
select * from Learner;
select * from Enrollment;
select * from Attendance;
select * from Batch;
select * from Trainer;


Go

insert into Attendance values(609,1,401,2026-02-12,'Present'),(610,2,402,2026-02-12,'Present'),(611,3,402,2026-02-12,'Absent');

GO

insert into Learner values(6,'lakshmana','lakshaman@gmail.com',23,'coimbatore'),(7,'lama','lama@gmail.com',21,'pune'),(8,'govind','gov@gmail.com',23,'pune');

Go

insert into Course values(205,'AI and DL',4,'Core idea on AI and Deep Learning'),(206,'cloud',5,'Cloud basics');

Go


select course_duration,course_description from Course where course_duration > 3;

GO 

select * from Learner where city = 'coimbatore';

Go

select attendance_id,attendance_date from Attendance where attendance_status='Present';

Go 

delete from Attendance where attendance_id = 607;

