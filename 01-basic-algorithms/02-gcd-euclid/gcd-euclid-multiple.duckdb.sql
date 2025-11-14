WITH RECURSIVE
    numbers(index, value) AS (
        -- VALUES
        --     (1, 48),
        --     (2, 18),
        --     (3, 15),
        VALUES
            (1, 14),
            (2, 28),
            (3, 35),
            (4, 21),
    ),
    numbers_gcd(index, gcd) AS (
        SELECT
            1 as index,
            abs((FROM numbers SELECT value WHERE index = 1)) as gcd,
        UNION ALL
        FROM numbers_gcd
        SELECT
            index + 1 as index,
            (SELECT gcd FROM gcd WHERE remainder = 0) as gcd,
        WHERE index < (FROM numbers SELECT max(index))
    ),
    gcd(gcd, remainder) AS (
        FROM numbers_gcd
        SELECT
            numbers_gcd.gcd,
            (FROM numbers SELECT value WHERE numbers.index = numbers_gcd.index + 1)
        UNION ALL
        FROM gcd
        SELECT
            remainder,
            gcd % remainder,
        WHERE remainder != 0
    )

-- SELECT a, b, gcd
FROM numbers_gcd
-- WHERE remainder = 0
;
