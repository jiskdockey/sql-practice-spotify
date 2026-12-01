# sql-practice-spotify
Practicing basic SQL queries and visualisations in Power BI using my own Spotify listening data.

## Project description: Mini Spotify Wrapped
In an effort to upskill and improve my data management capabilities beyond Excel, I wanted to try learning SQL. After taking a free introductory course on Codecademy, I wanted to apply what I'd learned using a real dataset. I decided to use my personal Spotify listening history as a testing ground, which I accessed from the Spotify account settings.

This data is different than Spotify Wrapped, in that it collects data on how long you listened to a track within a single playback session rather than the number of times you listened to one track in one year. Although, you can use SQL to count the number of times a specific song, artist or album appears in your listening history - which is what I tried doing.

I used _postgreSQL_ as the database management system, and _DBeaver_ to run SQL queries.

## Power BI data visualisations
### Top 15 artists, by total number of times played
![top 15 artists](https://github.com/jiskdockey/sql-practice-spotify/blob/main/pbix/top_15_artists.png)

| Artist  | Total number of plays |
| ------------- | ------------- |
| beabadoobee | 1902 |
| Weezer | 1127 |
| Fall Out Boy | 978 |
| Lana Del Rey | 726 |
| NMIXX | 708 |
| Malcolm Todd | 592 |
| Clairo | 569 |
| Paramore | 569 |
| Charli xcx | 537 |
| Streaming Music Studios | 511 |
| Sleeping With Sirens | 502 |
| SZA | 484 |
| Steven Universe | 471 |
| underscores | 457 |
| aespa | 379 |

### Top 30 tracks, by total number of times played
![top 30 tracks](https://github.com/jiskdockey/sql-practice-spotify/blob/main/pbix/top_30_tracks.png)

| Track | Artist | Total number of plays |
| ------------- | ------------- | ------------- |
| Memories | beabadoobee | 274 |
| Sun Has Set | beabadoobee | 271 |
| 404 (New Era) | KiiiKiii | 167 |
| 10:36 | beabadoobee | 163 |
| Crescendo | NMIXX | 162 |
| All I Did Was Dream of You | beabadoobee, The Marias | 157 |
| I Saw Your Face | Malcolm Todd | 153 |
| G.I.N.A.S.F.S. | Fall Out Boy | 145 |
| Pristine | Snail Mail | 144 |
| West Coast | Lana Del Rey | 137 |
| I Just Threw Out The Love Of My Dreams | Weezer | 135 |
| Sex | The 1975 | 134 |
| Write Me A Letter | beabadoobee | 133 |
| The Peace | underscores | 131 |
| Postcards and Polaroids | Sleeping With Sirens | 128 |
| MakeDamnSure | Taking Back Sunday | 125 |
| Talk | beabadoobee | 125 |
| Don't Let Go | Weezer | 121 |
| Human Extinction | WOODZ | 118 |
| It's Alright | beabadoobee | 112 |
| PORTAL | DIMO REX | 110 |
| Across The Sea | Weezer | 108 |
| Gravel to Tempo | Hayley Kiyoko | 107 |
| White Lightning | Ryan Beatty | 107 |
| Swing, Swing | The All-American Rejects | 100 |
| Radio | beabadoobee | 94 |
| Zombie | The Smashing Pumpkins, YUNGBLUD | 93 |
| Ditto | NewJeans | 90 |
| Eye for an Eye | James Ivy | 90 |
| She's My Winona | Fall Out Boy | 90 |
| Sugar, We're Goin Down | Fall Out Boy | 90 |

### Top 30 albums, by total number of times played
![top 30 albums](https://github.com/jiskdockey/sql-practice-spotify/blob/main/pbix/top_30_albums.png)

| Album | Artist | Total number of plays |
| ------------- | ------------- | ------------- |
| Pylon | beabadoobee | 547 |
| Beatopia | beabadoobee | 427 |
| Immunity | Clairo | 375 |
| Infinity On High | Fall Out Boy | 364 |
| Pinkerton | Weezer | 327 |
| Ctrl | SZA | 325 |
| U | underscores | 322 |
| Heavy Serenade | NMIXX | 290 |
| From Under The Cork Tree | Fall Out Boy | 274 |
| Ultraviolence | Lana Del Rey | 260 |
| Lush | Snail Mail | 244 |
| Memories | beabadoobee | 235 |
| Do That Again | Malcolm Todd | 229 |
| Weezer (Green Album) | Weezer | 227 |
| Louder Now | Taking Back Sunday | 218 |
| Sweet Fortune | Ryan Beatty | 214 |
| Folie a Deux | Fall Out Boy | 211 |
| Pinkerton - Deluxe Edition | Fall Out Boy | 201 |
| Stardew Valley - A Piano Collection | ConcernedApe | 200 |
| Let's Cheers To This | Sleeping With Sirens | 197 |
| Heaven knows | PinkPantheress | 195 |
| Norman Fucking Rockwell! | Lana Del Rey | 192 |
| Sun Has Set | beabadoobee | 192 |
| The 1975 | The 1975 | 178 |
| Music, Fashion, Film | Charli xcx | 176 |
| Delulu Pack | KiiiKiii | 167 |
| This Is How Tomorrow Moves | beabadoobee | 164 |
| Weezer (Teal Album) | Weezer | 159 |
| All I Did Was Dream of You | beabadoobee, The Marias | 157 |
| Sweet Boy | Malcolm Todd | 151 |

## Creating the database
Spotify exports your data as a .json file, so I used an online JSON to CSV converter to visualise the data as a spreadsheet. I was only interested in metrics like the names of the artists, songs and albums I was listening to, at what times and for how long, so I filtered out these columns and created tables based on them. As this data covers the whole year, it has been split into 3 datasets spanning 4 months each, so I created multiple tables to reflect this.
```
CREATE TABLE streaming_history_1 (
  ts TIMESTAMP,
  master_metadata_track_name VARCHAR(255),
  master_metadata_album_artist_name VARCHAR(255),
  master_metadata_album_album_name VARCHAR(255),
  ms_played INT
);
```
After creating the 3 tables, I needed to merge them into one big master database using `UNION`. This would merge data based on matching columns.
```
CREATE TABLE streaming_history_2026 AS (
  SELECT ts, master_metadata_album_artist_name, master_metadata_track_name, master_metadata_album_album_name, ms_played FROM streaming_history
  UNION 
  SELECT ts, master_metadata_album_artist_name, master_metadata_track_name, master_metadata_album_album_name, ms_played FROM streaming_history_2
  UNION
  SELECT ts, master_metadata_album_artist_name, master_metadata_track_name, master_metadata_album_album_name, ms_played FROM streaming_history_3
);
```
And finally, to make things easier for myself, I decided to rename the columns for future reference using `RENAME COLUMN`.
artistName
```
ALTER TABLE streaming_history_2026
RENAME COLUMN master_metadata_album_artist_name to artistName;
```
trackName
```
ALTER TABLE streaming_history_2026
RENAME COLUMN master_metadata_track_name to trackName;
```
albumName
```
ALTER TABLE streaming_history_2026
RENAME COLUMN master_metadata_album_album_name to albumName;
```
## Converting listening time from milliseconds to minutes
Spotify collects time listened to a song in milliseconds, `ms_played`, rather than seconds or minutes, probably just for precision reasons when accounting for one stream of a song. I wanted to convert this into minutes for data visualisation purposes.

Firstly, adding a column called `totalMinutes`.
```
ALTER TABLE streaming_history_2026
ADD COLUMN totalMinutes numeric(10, 2);
```
I needed to use a nested query to pull data from `ms_played` to populate `totalMinutes`. There are 60000 milliseconds in 1 minute, but songs played for less than a minute still needed to be counted as Spotify treats songs that are listened to for at least **30 seconds** for it to count as a stream.
```
UPDATE streaming_history_2026 as sh
SET totalMinutes = s.totalMinutes
FROM (
	SELECT trackName, artistName, ROUND(SUM(ms_played) / 60000.0, 2) AS totalMinutes
	FROM streaming_history_2026
	GROUP BY  trackName, artistName
	ORDER BY totalMinutes desc
) AS s
WHERE sh.trackName = s.trackName AND sh.artistName = s.artistName;
```
## Top most played tracks
```
SELECT trackName, COUNT(*) AS trackPlays
FROM streaming_history_2026
GROUP BY trackName
ORDER BY trackplays DESC;
```
```
ALTER TABLE streaming_history_2026
ADD COLUMN trackPlays INT;
```
Again, a nested query is used to populate data into `trackPlays` based on how many times a certain `trackName` appears in the database. Also, since sometimes artists share song titles, I had to select the `artistName` as well.
```
UPDATE streaming_history_2026 AS sh
SET trackPlays = s.trackPlays
FROM (
  SELECT artistName, trackName, COUNT(*) AS trackPlays
  FROM streaming_history_2026
  GROUP BY artistName, trackName
) AS s
WHERE sh.trackName = s.trackName AND sh.artistName = s.artistName;
```
To view your top 10 tracks by how many times it's been played:
```
SELECT DISTINCT artistName, trackName, trackPLays
FROM streaming_history_2026
ORDER BY trackPlays DESC
LIMIT 10;
```
I then followed this query structure to create columns for how many times an artist and album has been played.
