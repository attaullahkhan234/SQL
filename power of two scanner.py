# Power of Two Scanner

def remove_rightmost_set_bit(n):
    return n & (n - 1)

def is_power_of_two(n):
    return n > 0 and (n & (n - 1)) == 0

def is_power_of_four(n):
    return is_power_of_two(n) and (n & 0x55555555) != 0

def is_power_of_eight(n):
    return is_power_of_two(n) and (n.bit_length() - 1) % 3 == 0

def fast_power(base, exponent):
    result = 1
    while exponent > 0:
        if exponent & 1:
            result *= base
        base *= base
        exponent >>= 1
    return result

n = int(input("Enter a number: "))

print("After removing rightmost set bit:", remove_rightmost_set_bit(n))
print("Power of 2:", is_power_of_two(n))
print("Power of 4:", is_power_of_four(n))
print("Power of 8:", is_power_of_eight(n))
print("2 raised to the power 5:", fast_power(2, 5))