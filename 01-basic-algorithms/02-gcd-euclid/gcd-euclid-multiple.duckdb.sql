WITH RECURSIVE
    numbers(index, value) AS (
        VALUES
            -- (1, 48),
            -- (2, 18),
            -- (3, 15),
            (1, 14),
            (2, 28),
            (3, 35),
            (4, 21),
    ),
    gcd(index, gcd, remainder) AS (
        SELECT
            2 as index,
            abs((FROM numbers SELECT value WHERE index = 1)) as gcd,
            abs((FROM numbers SELECT value WHERE index = 2)) as remainder,
        UNION ALL
        FROM gcd
        SELECT
            if(gcd % remainder = 0, index + 1, index) as index,
            remainder as gcd,
            if(
                gcd % remainder = 0,
                coalesce(abs((FROM numbers SELECT value WHERE numbers.index = gcd.index + 1)), 0),
                gcd % remainder
            ) as remainder,
        WHERE remainder != 0
    )

-- SELECT a, b, gcd
FROM gcd
-- WHERE remainder = 0
;
