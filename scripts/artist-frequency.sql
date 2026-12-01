-- How many times an artist has been played
SELECT artistName, COUNT(*) AS artistPlays
FROM streaming_history_2026
GROUP BY artistName
ORDER BY artistPlays DESC

-- Add as new column
alter table streaming_history_2026
add column artistPlays INT;

UPDATE streaming_history_2026 AS sh
SET artistPlays = s.artistPlays
FROM (
  SELECT artistName, COUNT(*) AS artistPlays
  FROM streaming_history_2026
  GROUP BY artistName
) AS s
WHERE sh.artistName = s.artistName;

-- Top 15 artists by most times played
select distinct artistName, artistPLays
FROM streaming_history_2026
ORDER BY artistPlays DESC
LIMIT 15;