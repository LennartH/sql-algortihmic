def count_recursive(counts: list[int] | None = None) -> list[int]:
    if (counts is None):
        counts = [1]
    if len(counts) >= 10:
        return counts
    
    counts.append(counts[-1] + 1)
    return count_recursive(counts)


def count_loop() -> list[int]:
    counts = [1]
    while len(counts) < 10:
        counts.append(counts[-1] + 1)
    return counts


if __name__ == '__main__':
    result = count_loop()
    # result = count_recursive()
    print(result)
