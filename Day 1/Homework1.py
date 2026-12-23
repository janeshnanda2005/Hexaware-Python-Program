
learners_course = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"},
    {"id": 105, "name": "Karan", "course": "Python"}
]

learners_score = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 92}
]

enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java"),
    (105, "Python")
]

attendance = [
    {"id": 101, "name": "Amit", "present": 18, "total": 20},
    {"id": 102, "name": "Neha", "present": 15, "total": 20},
    {"id": 103, "name": "Raj", "present": 20, "total": 20},
    {"id": 104, "name": "Priya", "present": 12, "total": 20}
]


def search_by_course(learners, course_name):
    result = []

    for learner in learners:
        if learner["course"] == course_name:
            result.append(learner)

    return result


def sort_by_score(learners):
    result = learners.copy()

    for i in range(1, len(result)):
        key = result[i]
        j = i - 1

        while j >= 0 and result[j]["score"] < key["score"]:
            result[j + 1] = result[j]
            j -= 1

        result[j + 1] = key

    return result



def find_duplicate_enrollments(enrollments):
    seen = set()
    duplicates = set()


    for en in enrollments:
        if enrollment in seen:
            duplicates.append(en)
        else:
            seen.add(enrollment)
    return list(duplicates)

def calculate_attendance_percentage(attendance):
    result = []

    for learner in attendance:
        if learner["total"] == 0:
            percentage = 0
        else:
            percentage = (learner["present"] / learner["total"]) * 100

        result.append((learner["name"], percentage))

    return result


def find_top_two(learners):
    first = None
    second = None

    for learner in learners:
        if first is None or learner["score"] > first["score"]:
            second = first
            first = learner
        elif second is None or learner["score"] > second["score"]:
            second = learner

    result = []

    if first is not None:
        result.append(first)

    if second is not None:
        result.append(second)

    return result


print("Search Learners by Course")
print(search_by_course(learners_course, "Python"))

print("Sort Learners by Assessment Score")
print(sort_by_score(learners_score))

print("Detect Duplicate Enrollments")
print(find_duplicate_enrollments(enrollments))

print("Calculate Attendance Percentage")
print(calculate_attendance_percentage(attendance))

print("Find Top Two Learners")
print(find_top_two(learners_score))
