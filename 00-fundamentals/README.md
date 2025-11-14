# Fundamentals or "if all you have is a hammer"

```
WITH RECURSIVE
    counting_cte AS (                          def count_loop() -> list[int]:
        SELECT 1 as counter <--------------------> counts = [1]
        UNION ALL
        SELECT counter + 1 as counter <-----+ +--> while len(counts) < 10:
        FROM counting_cte                   +-|-->     counts.append(counts[-1] + 1)
        WHERE counter < 10 <------------------+
    )                                          +-> return counts
                                               |
SELECT *                                       |
FROM counting_cte; <---------------------------+
```