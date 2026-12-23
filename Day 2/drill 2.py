courses = {    "Python Basics": ["Advanced Python"],  
"Advanced Python": ["Machine Learning"],   
 "SQL": ["Data Analytics"],   
"Machine Learning": []}

from collections import deque

def bfs(graph,start):
    visited = {start}
    queue = deque([start])

    while queue:
        node = queue.popleft()
        print(node)

        for neigh in graph[node]:
            if neigh not in visited:
                visited.add(neigh)
                queue.append(neigh)
bfs(courses,"Python Basics")

def finder(graph,start,target):
    visited = {start}
    queue = deque([(start, [start])])

    while queue:
        node,path = queue.popleft()

        if node == target:
            return path
        
        for neigh in graph[node]:
            if neigh not in visited:
                visited.add(neigh)
                queue.append((neigh, path + [neigh]))
    return None

print(finder(courses, "Python Basics", "Machine Learning"))

def pointer(arr):
    res = []
    i = 0
    j = 0
    while i < len(arr) and j < len(arr):
        if arr[i] == arr[j]:
            res.append(arr[i])
            i+=2
            j+=1
        else:
            res.append(arr[i])
            i+=1
            j+=1
    return res

print(pointer([101,101,102,103,104,105]))

def max_att(att,k):
    curr = sum(att[:k])