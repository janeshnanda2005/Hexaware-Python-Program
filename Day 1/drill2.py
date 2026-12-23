learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"}
]

def search_learner(learners,learner_id):
    left = 0
    right = len(learners) - 1

    while left <= right:
        mid = (right+left) //2

        if learners[mid]["id"] == learner_id:
            return mid,learners[mid]["name"]
        elif learners[mid]["id"] > learner_id:
            right = mid - 1
        else:
            left = mid + 1
    return None

print(search_learner(learners, 103))
print(search_learner(learners, 105))

learners = [
    {"id": 101, "name": "Amit", "course": "Python", "score": 85},
    {"id": 102, "name": "Neha", "course": "Java", "score": 92},
    {"id": 103, "name": "Raj", "course": "Python", "score": 78},
    {"id": 104, "name": "Priya", "course": "SQL", "score": 88}
]


def sort_learners(learners):
    n = len(learners)
    for i in range(n):
        for j in range(0,n-i-1):
            if learners[j]["score"] > learners[j+1]["score"]:
                learners[j],learners[j+1] = learners[j+1],learners[j]
    
    for x in learners:
        print(x,end = " ")

sort_learners(learners)

enrollments = [(101, "Python"),(102, "Java"),(103, "Python"),(101, "Python"),(104, "SQL"),(102, "Java")]

def find_duplicates(enrollments):
    key = []
    s = set()

    for i in enrollments:
        if i[0] not in s:
            s.add(i[0])
        else:
            key.append(i)

    return key

print("The Duplicate keys",find_duplicates(enrollments))


daily_attendance = [20, 18, 22, 19, 21]

def compute_running_drill(arr):
    summ = 0
    res = []
    for i in arr:
        summ+=i
        res.append(summ)
    return res 

print("Computing Daily Attendance",compute_running_drill(daily_attendance))
