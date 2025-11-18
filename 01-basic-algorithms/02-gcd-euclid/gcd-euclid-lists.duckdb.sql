WITH RECURSIVE
    lists(id, numbers) AS (
        VALUES
            (1, [14, 28, 35, 21]),
            (2, [48, 18, 15]),
            (3, [100, 25]),
            (4, [17, 13, 23]),
            (5, [0, 5]),
            (6, [12, -8]),
            (7, [7, 0]),
    ),
    lists_gcd(id, numbers, index, gcd) AS (
        FROM lists
        SELECT
            id,
            numbers,
            1 as index,
            abs(numbers[1]) as gcd,
        UNION ALL
        FROM lists_gcd
        JOIN gcd ON lists_gcd.id = gcd.id AND gcd.remainder = 0
        SELECT
            lists_gcd.id,
            numbers,
            index + 1 as index,
            gcd.gcd,
        WHERE index < length(numbers) AND lists_gcd.gcd != 1
    ),
    gcd(id, gcd, remainder) AS (
        FROM lists_gcd
        SELECT
            id,
            gcd,
            numbers[index + 1],
        UNION ALL
        FROM gcd
        SELECT
            id,
            remainder,
            gcd % remainder,
        WHERE remainder != 0
    )

FROM lists_gcd
SELECT id, numbers, gcd
WHERE index = length(numbers) OR gcd = 1
ORDER BY id
;
