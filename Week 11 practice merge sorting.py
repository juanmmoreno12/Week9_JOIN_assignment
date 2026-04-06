def mergeSort(values):
    if len(values) > 1:
        mid = len(values) // 2
        left = values[:mid]
        right = values[mid:]
        mergeSort(left)
        mergeSort(right)
    
    i = 0 # left index
    j = 0 # right index
    k = 0 # destination index
    
    while i < len(left) and j < len(right):
        if left[i] < right[j]:
            values[k] = left[i]
            i = i + 1
        else:
            values[k] = right[j]
            j = j + 1
        k = k + 1
    
    while i < len(left):
        values[k] = left[i]
        i = i + 1
        k = k + 1
    
    while j < len(right):
        values[k] = right[j]
        j = j + 1
        k = k + 1
        # main
        numbers = [6, 5, 12, 10, 9, 1]
        print("Original: ")
        print(numbers)
        mergeSort(numbers)
        print("Sorted: ")
        print(numbers)

