WITH RECURSIVE
    counting_cte AS (
        SELECT 1 as counter
        UNION ALL
        SELECT counter + 1 as counter
        FROM counting_cte
        WHERE counter < 10
    )

SELECT *
FROM counting_cte;