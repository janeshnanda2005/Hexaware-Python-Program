attendance = [20, 18, 22, 19, 21, 25, 23]
# Find the maximum attendance total over any three consecutive days.
 
# Problem B – Rolling Average of Assessment Scores
scores = [70, 80, 90, 60, 85, 95]
# Calculate the average of every three consecutive scores.
# Expected output:
# [80.0, 76.67, 78.33, 80.0]
 
 
# Problem C – Longest Attendance Streak
# Given:
ones = [1, 1, 0, 1, 1, 1, 0, 1]
# Here, 1 means present and 0 means absent.
# Find the longest consecutive attendance streak.
# Expected answer: 3.
k =3
cal = sum(attendance[:k])
maxxer = 0
for i in range(len(attendance)- k +1):
    maxxer = sum(attendance[i:i+k])
    if maxxer > cal:
        cal = maxxer
print(cal)

res = []
k = 3
cal = 0
for i in range(len(scores)- k + 1):
    cal =sum(scores[i:i+k]) / k
    res.append(cal)
print(res)

counter = 0
curr = 0
for i in ones:
    if i == 1:
        curr+=1
    else:
        counter = max(counter,curr)
        curr = 0
    counter = max(counter,curr)
print(counter)