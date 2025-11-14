from collections.abc import Iterable


def calculate_gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        remainder = a % b
        a = b
        b = remainder
    return a


def gcd_of(numbers: Iterable[int]) -> int:
    iterator = iter(numbers)

    gcd = abs(next(iterator))
    for value in iterator:
        gcd = calculate_gcd(gcd, value)
        if gcd == 1:
            break
    
    return gcd


if __name__ == '__main__':
    examples = [
        (48, 18, 24),
        (100, 25),
        (17, 13),
        (0, 5),
        (12, -8),
        (7, 0),
        (14, 28, 35, 21),
    ]
    for numbers in examples:
        gcd = gcd_of(numbers)
        print(f"gcd({numbers}) = {gcd}")
