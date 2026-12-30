/*The practice db has one table "bets" with columns 
"player_id" TEXT, "timestamp" TEXT, "game" TEXT, "bet_type" TEXT,
 "bet_selection" TEXT, "stake" TEXT, "winning_number" TEXT, "outcome" TEXT);
*/

WITH payouts AS(
    SELECT 
    CAST(stake AS REAL) AS stake,
    CASE
        WHEN outcome = 'win' AND bet_type = 'number' 
            THEN CAST(stake AS FLOAT) *36
        WHEN outcome = 'win' AND bet_type = 'color' 
            THEN CAST(stake AS FLOAT) * 2
        WHEN outcome = 'win' AND bet_type = 'parity' 
            THEN CAST(stake AS FLOAT) * 2
        ELSE 0
        END AS payout 
    FROM bets
    WHERE timestamp >= '2026-12-01' 
    AND timestamp < '2027-01-01'
)

SELECT 
    SUM(CAST(stake AS FLOAT)) total_staked,
    SUM(CAST(payout AS FLOAT)) total_payout,
    SUM(payout) / SUM(stake) * 100 AS rtp_percent 
FROM payouts;
