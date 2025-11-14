WITH RECURSIVE
    fibonacci(counter, previous, value) AS (
        VALUES (3, 1, 1)
        UNION ALL
        SELECT 
            counter + 1 as counter,
            value as previous,
            value + previous as value
        FROM fibonacci
        WHERE counter < 10
    )


SELECT * FROM (VALUES (0), (1)) AS t(value)
UNION ALL
SELECT value
FROM fibonacci;