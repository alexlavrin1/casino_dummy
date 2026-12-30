SELECT bet_type, 
    COUNT(*) AS bet_count,
    DATE(timestamp) AS bet_date,
    SUM(CAST(stake AS FLOAT)) AS total_staked,
    SUM(CASE
        WHEN outcome = 'win' AND bet_type = 'number' 
            THEN CAST(stake AS FLOAT) *36
        WHEN outcome = 'win' AND bet_type = 'color' 
            THEN CAST(stake AS FLOAT) * 2
        WHEN outcome = 'win' AND bet_type = 'parity' 
            THEN CAST(stake AS FLOAT) * 2
        ELSE 0
    END) * 100/ SUM(CAST(stake AS FLOAT)) AS rtp_percent
FROM bets
WHERE timestamp >= '2026-12-01' 
    AND timestamp < '2027-01-01'
    AND CAST(stake AS FLOAT) >= 20
GROUP BY bet_type, bet_date
ORDER BY bet_date, bet_type;