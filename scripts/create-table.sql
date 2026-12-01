-- Creating the tables and importing the csv files to populate data
CREATE TABLE streaming_history_1 (
ts TIMESTAMP,
master_metadata_track_name VARCHAR(255),
master_metadata_album_artist_name VARCHAR(255),
master_metadata_album_album_name VARCHAR(255),
ms_played INT
);

CREATE TABLE streaming_history_2 (
ts TIMESTAMP,
master_metadata_track_name VARCHAR(255),
master_metadata_album_artist_name VARCHAR(255),
master_metadata_album_album_name VARCHAR(255),
ms_played INT
);

CREATE TABLE streaming_history_3 (
ts TIMESTAMP,
master_metadata_track_name VARCHAR(255),
master_metadata_album_artist_name VARCHAR(255),
master_metadata_album_album_name VARCHAR(255),
ms_played INT
);
