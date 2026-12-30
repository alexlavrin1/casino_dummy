SELECT player_id, outcome, DATE(timestamp) AS bet_date, stake, bet_type
FROM bets
WHERE timestamp >= '2026-11-01' 
    AND timestamp < '2026-12-01'
    AND CAST(stake AS FLOAT) >= 20
ORDER BY outcome, CAST(stake AS FLOAT) DESC;