# SQLite roulette practice

This project is for practicing SQL with synthetic EU roulette bets from November and December 2026. The goal is to explore player activity and calculate win rates and RTP.

The data is in `casino_dummy/roulette_bets.csv` and the SQLite database is `casino_dummy/casino.db`, in the `bets` table. Each row describes a bet, its selection, stake, winning number, and outcome. Stakes were imported as text, so the queries convert them to numbers for calculations.

The SQL files in `casino_dummy` are the following:

1. `november_stakes.sql`. This shows November bets with stakes of at least 20, grouped visually by outcome and sorted by stake.
2. `players_december.sql`. This counts December bets for each player and bet type, showing combinations with more than five bets.
3. `december_bets.sql`. This shows daily bet counts, total stakes, and RTP for each bet type in December, including only stakes of at least 20.
4. `rtp_total.sql`. This calculates the total stake, total payout, and overall RTP for December bets.
5. `win_rates.sql`. This counts bets and wins and calculates the win percentage for each bet type across both months.
