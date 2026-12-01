-- How many times a track has been played, or top most played tracks
SELECT trackName, COUNT(*) AS trackPlays
FROM streaming_history_2026
GROUP BY trackName
ORDER BY trackplays DESC;

-- Add as new column
alter table streaming_history_2026
add column trackPlays INT;

UPDATE streaming_history_2026 AS sh
SET trackPlays = s.trackPlays
FROM (
  SELECT trackName, COUNT(*) AS trackPlays
  FROM streaming_history_2026
  GROUP BY trackName
) AS s
WHERE sh.trackName = s.trackName;

-- Top 15 tracks by most times played
select distinct artistName, trackName, trackPLays
FROM streaming_history_2026
ORDER BY trackPlays DESC
LIMIT 15;