WITH RECURSIVE
    fibonacci(counter, value) USING KEY (counter) AS (
        VALUES
            (1, 0),
            (2, 1),
            (3, 1),
        UNION
        SELECT
            c.counter + 1,
            p.value + c.value,
        FROM fibonacci AS c
        JOIN recurring.fibonacci AS p ON p.counter = c.counter - 1
        WHERE c.counter < 10
    )

SELECT value
FROM fibonacci;