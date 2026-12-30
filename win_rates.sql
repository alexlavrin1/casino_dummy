SELECT bet_type, COUNT(*) AS bet_count,
    SUM(
        CASE
            WHEN outcome = 'win' THEN 1
            ELSE 0
        END
    ) AS win_count,
    SUM(
        CASE
            WHEN outcome = 'win' THEN 1
            ELSE 0
        END
    ) * 100.0 / COUNT(*)  AS win_rate
FROM bets
GROUP BY bet_type 
