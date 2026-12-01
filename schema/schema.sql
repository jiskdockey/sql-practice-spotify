-- public.streaming_history_2026 definition
-- Drop table
-- DROP TABLE streaming_history_2026;

create table streaming_history_2026 (
	ts timestamp null,
	artistname varchar(255) null,
	trackname varchar(255) null,
	albumname varchar(255) null,
	ms_played int4 null,
	trackplays int4 null,
	artistplays int4 null,
	totalminutes numeric(10, 2) null,
	albumplays int4 null
);
