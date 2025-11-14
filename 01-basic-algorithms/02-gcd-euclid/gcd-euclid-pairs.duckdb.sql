WITH RECURSIVE
    pairs(a, b) AS (
        VALUES
            (48, 18),
            (100, 25),
            (17, 13),
            (0, 5),
            (-12, 8),
            (7, 0),
    ),
    gcd(a, b, gcd, remainder) AS (
        FROM pairs
        SELECT
            a, b,
            abs(b) as gcd,
            abs(a) % abs(b) as remainder,
        UNION ALL
        FROM gcd
        SELECT
            a, b,
            remainder as gcd,
            gcd % remainder as remainder,
        WHERE remainder != 0
    )

SELECT a, b, gcd
FROM gcd
WHERE remainder = 0;
