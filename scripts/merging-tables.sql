
-- Creating a new table for 2026 by merging the 3 existing tables together
CREATE TABLE streaming_history_2026 AS (
SELECT ts, master_metadata_album_artist_name, master_metadata_track_name, master_metadata_album_album_name, ms_played FROM streaming_history
UNION 
SELECT ts, master_metadata_album_artist_name, master_metadata_track_name, master_metadata_album_album_name, ms_played FROM streaming_history_2
UNION
SELECT ts, master_metadata_album_artist_name, master_metadata_track_name, master_metadata_album_album_name, ms_played FROM streaming_history_3
);

-- Renaming the columns for easier reference
ALTER TABLE streaming_history_2026
RENAME COLUMN master_metadata_album_artist_name to artistName;

ALTER TABLE streaming_history_2026
RENAME COLUMN master_metadata_track_name to trackName;

ALTER TABLE streaming_history_2026
RENAME COLUMN master_metadata_album_album_name to albumName;
