-- Converting milliseconds into minutes
ALTER TABLE streaming_history_2026
ADD COLUMN totalMinutes numeric(10, 2);

-- Adding as new column
update streaming_history_2026 as sh
set totalMinutes = s.totalMinutes
from (
	select trackName, artistName, round(sum(ms_played) / 60000.0, 2) as totalMinutes
	from streaming_history_2026
	group by trackName, artistName
	order by totalMinutes desc
) as s
WHERE sh.trackName = s.trackName AND sh.artistName = s.artistName;

-- Top 15 tracks with the longest time spent listening to
select distinct artistName, trackName, totalMinutes
FROM streaming_history_2026
ORDER BY totalMinutes DESC
LIMIT 15;
