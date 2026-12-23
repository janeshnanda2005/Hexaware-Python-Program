create TABLE TMS_PractiseDB(
learner_id int primary key,
learner_name varchar(200) not null,
email varchar(100) unique not null,
age int check(age > 15),
city varchar(50) default('chennai')
);

INSERT INTO TMS_PractiseDB
(learner_id, learner_name, email, age, city)
VALUES
(2, 'Priya', 'priya@gmail.com', 22, 'Chennai'),
(3, 'Karthik', 'karthik@gmail.com', 20, 'Madurai'),
(4, 'Divya', 'divya@gmail.com', 23, 'Bangalore'),
(5, 'Rahul', 'rahul@gmail.com', 19, 'Kochi');


select * from TMS_PractiseDB;

select learner_name,city from TMS_PractiseDB;

go

select * from TMS_PractiseDB where city='Chennai';

go

select * from TMS_PractiseDB where age > 20;

go

select * from TMS_PractiseDB where learner_name Like 'A%';

update TMS_PractiseDB set city = 'coimbatore' where learner_id = 4;

go

update TMS_PractiseDB set age = 27 where learner_id = 2;

go

delete from TMS_PractiseDB where learner_id = 5;


select * from TMS_PractiseDB;
