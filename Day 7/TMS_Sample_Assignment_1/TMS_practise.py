learners = [
    {"id": 101, "name": "Amit", "score": 85},
    {"id": 102, "name": "Bhavi", "score": 72},
    {"id": 103, "name": "Ravi", "score": 90},
    {"id": 104, "name": "Neha", "score": 65},
    {"id": 105, "name": "Karan", "score": 85}
]

target = 103

for l in learners:
    if l['id'] == target:
        print("found",l)
        break
else:
    print("Not found")

l = []
for sc in learners:
    l.append(sc['score'])
l.sort()
print(l)


scores = list({learner["score"] for learner in learners})
print(scores)


average = sum(scores) / len(scores)

print("\n4. Average Score:", average)