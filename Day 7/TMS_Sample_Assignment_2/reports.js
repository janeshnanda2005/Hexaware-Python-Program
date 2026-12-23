// Run after selecting the TMS_sample database in mongosh.

// Pipeline 1 - Learner enrollment report
db.learners.aggregate([{$lookup:{from:"enrollments",localField:"learner_id",foreignField:"learner_id",as:"enrollment_details"}},{$project:{_id:0,learner_id:1,learner_name:1,enrollment_details:1}}]);

// Pipeline 2 - Enrollment-wise learner details
db.enrollments.aggregate([{$lookup:{from:"learners",localField:"learner_id",foreignField:"learner_id",as:"learner_details"}},{$unwind:"$learner_details"},{$project:{_id:0,enrollment_id:1,course_name:"$course",learner_name:"$learner_details.learner_name"}}]);

// Pipeline 3 - Feedback sentiment report
db.learner_feedback.aggregate([{$project:{learner_name:"$name",course:1,rating:1,sentiment:{$switch:{branches:[{case:{$gte:["$rating",4]},then:"Positive"},{case:{$eq:["$rating",3]},then:"Neutral"}],default:"Negative"}}}},{$group:{_id:"$sentiment",total_feedback:{$sum:1},average_rating:{$avg:"$rating"}}},{$sort:{total_feedback:-1}}]);

// Pipeline 4 - Activity summary report
db.activity_log.aggregate([{$group:{_id:"$action",total_activities:{$sum:1},successful_activities:{$sum:{$cond:["$success",1,0]}},failed_activities:{$sum:{$cond:["$success",0,1]}}}},{$sort:{total_activities:-1}},{$project:{_id:0,action:"$_id",total_activities:1,successful_activities:1,failed_activities:1}}]);
