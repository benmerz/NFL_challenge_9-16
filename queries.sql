Select *
from playdata inner join roster
on roster.id = playdata.PlayerID;

Select * from roster;
Select * from playdata;


Select yards_gained as total_yards
FROM playdata
Where posteam = 'PIT' 
Group by week;


Select receiver_player_name, receiver_id, rusher_player_name, rusher_id, yards_gained as total_yards
FROM playdata
Where posteam = 'PIT' 
Group by week;



SELECT 
  week,
  receiver_player_name, 
  receiver_id, 
  (SELECT headshot_url FROM roster WHERE player_id = playdata.receiver_id LIMIT 1) AS receiver_headshot_url,
  rusher_player_name, 
  rusher_id, 
  (SELECT headshot_url FROM roster WHERE player_id = playdata.rusher_id LIMIT 1) AS rusher_headshot_url,
  yards_gained AS total_yards,
  time,
  qtr
FROM playdata
WHERE posteam = 'PIT'
GROUP BY week, receiver_player_name, receiver_id, rusher_player_name, rusher_id, yards_gained, time, qtr;
-- Turn CSV into JSON