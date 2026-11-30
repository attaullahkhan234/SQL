items = input().split()

n = len(items)

for i in range(1 << n):
    subset = []
    for j in range(n):
        if i & (1 << j):
            subset.append(items[j])
    print(subset)

mask = int(input())
position = int(input())

if mask & (1 << position):
    print("Set")
else:
    print("Not set")

for i in range(1 << n):
    for j in range(n):
        if i & (1 << j):
            print(items[j], end=" ")
    print()

a = int(input())
b = int(input())

print(a ^ b)