Microsoft Windows [Version 10.0.26200.9711]
(c) Microsoft Corporation. All rights reserved.

C:\Users\DELL>mongosh
Current Mongosh Log ID: 6b2a550a5a998e552ab76ed7
Connecting to:          mongodb://127.0.0.1:27017/?directConnection=true&serverSelectionTimeoutMS=2000&appName=mongosh+2.14.4
Using MongoDB:          9.0.9
Using Mongosh:          2.14.4

For mongosh info see: https://www.mongodb.com/docs/mongodb-shell/

------
   The server generated these startup warnings when booting
   2026-12-22T08:46:36.340+05:30: Access control is not enabled for the database. Read and write access to data and configuration is unrestricted
------

test> show dbs
TMS            8.00 KiB
TMS_sample   372.00 KiB
admin         40.00 KiB
config        36.00 KiB
enrollments   40.00 KiB
learners      40.00 KiB
local         64.00 KiB
test> use TM
switched to db TM
TM> use TMS_sample
switched to db TMS_sample
TMS_sample> show collections
activity_log
course_content
enrollments
learner
learner_feedback
learners
validated_feedback
TMS_sample> db.activity_log.find()
[
  {
    _id: ObjectId('6b25007fa896bc6864aba434'),
    user_id: 101,
    action: 'course_enrolled',
    date: ISODate('2026-12-18T09:44:31.070Z'),
    success: true
  },
  {
    _id: ObjectId('6b2505a4a896bc6864aba435'),
    user_id: 102,
    user_name: 'janne',
    date: ISODate('2026-12-18T10:06:28.363Z'),
    success: true
  }
]
TMS_sample> db.learner_feedback.find()
[
  {
    _id: ObjectId('6b28ebd6bbd372c2ec837066'),
    learner_id: 101,
    name: 'Anusha',
    course: 'python',
    rating: 5,
    feedback: 'Excellent training'
  },
  {
    _id: ObjectId('6b28ebd6bbd372c2ec837067'),
    learner_id: 102,
    name: 'Ghose',
    course: 'AI and DL',
    rating: 5,
    feedback: 'Nice Training'
  },
  {
    _id: ObjectId('6b28ebd6bbd372c2ec837068'),
    learner_id: 103,
    name: 'Ram',
    course: 'java programming',
    rating: 4,
    feedback: 'Good training'
  }
]
TMS_sample> db.learner_feedback.aggregate({$match:{rating:5}})
[
  {
    _id: ObjectId('6b28ebd6bbd372c2ec837066'),
    learner_id: 101,
    name: 'Anusha',
    course: 'python',
    rating: 5,
    feedback: 'Excellent training'
  },
  {
    _id: ObjectId('6b28ebd6bbd372c2ec837067'),
    learner_id: 102,
    name: 'Ghose',
    course: 'AI and DL',
    rating: 5,
    feedback: 'Nice Training'
TMS_sample> db.learner_feedback.aggregate({$group:{_id:"$course",average_rating: {$avg:"$rating"}}});
[
  { _id: 'java programming', average_rating: 4 },
  { _id: 'python', average_rating: 5 },
  { _id: 'AI and DL', average_rating: 5 }
]
TMS_sample> db.learner_feedback.aggregate({$sort:{rating:-1}})
[
  {
    _id: ObjectId('6b28ebd6bbd372c2ec837066'),
    learner_id: 101,
    name: 'Anusha',
    course: 'python',
    rating: 5,
    feedback: 'Excellent training'
  },
  {
    _id: ObjectId('6b28ebd6bbd372c2ec837067'),
    learner_id: 102,
    name: 'Ghose',
    course: 'AI and DL',
    rating: 5,
    feedback: 'Nice Training'
  },
  {
    _id: ObjectId('6b28ebd6bbd372c2ec837068'),
    learner_id: 103,
    name: 'Ram',
    course: 'java programming',
    rating: 4,
    feedback: 'Good training'
  }
]
TMS_sample> db.learner_feedback.aggregate({$project :{_id:0,learner_name:1,course:1,rating:1}});
[
  { course: 'python', rating: 5 },
  { course: 'AI and DL', rating: 5 },
  { course: 'java programming', rating: 4 }
]
TMS_sample>