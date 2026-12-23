learner_ids = [101, 105, 109, 112, 115, 120, 125, 130, 135, 140]

def binary_search(learner_ids,target_id):
    left = 0
    right = len(learner_ids) - 1

    while left <= right:
        mid = left + (right - left)// 2

        if learner_ids[mid] == target_id:
            return mid
        elif learner_ids[mid] > target_id:
            right = mid - 1
        else:
            left = mid + 1

    return - 1

print(binary_search(learner_ids, 125))  # Expected: 6
print(binary_search(learner_ids, 115))  # Expected: 4
print(binary_search(learner_ids, 200))  # Expected: -1