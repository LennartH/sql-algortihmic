def fibonacci(length=10) -> list[int]:
    values = [0, 1, 1]
    while len(values) < length:
        next_value = values[-1] + values[-2]
        values.append(next_value)
    return values


if __name__ == '__main__':
    print(fibonacci())
