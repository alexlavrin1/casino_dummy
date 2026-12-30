SELECT bet_type, player_id, COUNT(*) AS bet_count 
FROM bets
WHERE timestamp >= '2026-12-01' 
    AND timestamp < '2027-01-01'
GROUP BY bet_type, player_id
HAVING COUNT(*) > 5
ORDER BY bet_count DESC;