WITH RECURSIVE
    fibonacci(counter, value) AS (
        VALUES
            (3, 0),
            (3, 1),
            (3, 1),
        UNION ALL
        FROM (
            FROM fibonacci
            UNION ALL
            FROM fibonacci
            SELECT 
                first(counter),
                list_sum(max(value, 2)),
        )
        SELECT
            counter + 1,
            value,
        WHERE counter < 10
    )

SELECT value
FROM fibonacci
WHERE counter = 10
;