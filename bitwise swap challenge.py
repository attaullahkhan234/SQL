

a = int(input("Enter first number: "))
b = int(input("Enter second number: "))


a = a + b
b = a - b
a = a - b

print("After normal swap:", a, b)


a = a ^ b
b = a ^ b
a = a ^ b

print("After XOR swap:", a, b)


n = int(input("Enter a number: "))
print("Double:", n << 1)

x = int(input("Enter first number: "))
y = int(input("Enter second number: "))

if (x ^ y) < 0:
    print("Different signs")
else:
    print("Same signs")

num = int(input("Enter number: "))
div = int(input("Enter divisor: "))

result = 0

while num >= div:
    num = num - div
    result = result + 1

print("Division result:", result)