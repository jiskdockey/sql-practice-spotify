-- How many times an artist has been played
SELECT albumName, COUNT(*) AS albumPlays
FROM streaming_history_2026
GROUP BY albumName
ORDER BY albumPlays DESC

-- Add as new column
alter table streaming_history_2026
add column albumPlays INT;

UPDATE streaming_history_2026 AS sh
SET albumPlays = s.albumPlays
FROM (
  SELECT artistName, albumName, COUNT(*) AS albumPlays
  FROM streaming_history_2026
  GROUP BY artistName, albumName
) AS s
WHERE sh.artistName = s.artistName and sh.albumName = s.albumName;

-- Top 15 albums by most times played
select distinct artistName, albumName, albumPlays
FROM streaming_history_2026
ORDER BY albumPlays DESC
LIMIT 15;
