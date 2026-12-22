SELECT code, speed, ram
FROM (
    SELECT code, speed, ram, (speed | ram) AS v
    FROM PC
) t
WHERE (v & (v / 2) & (v / 4) & (v / 8)) > 0;
