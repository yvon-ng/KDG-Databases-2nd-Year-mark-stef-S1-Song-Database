-- Delete all data from Performance table
DELETE FROM Performance;

-- Delete all data from Song table
DELETE FROM Song;

-- Delete all data from Artist table
DELETE FROM Artist;

-- Delete all data from Event table
DELETE FROM Event;

-- Inserting sample data into Event table
INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('SXSW Music Festival', TO_DATE('2024-03-11', 'YYYY-MM-DD'), TO_DATE('2024-03-20', 'YYYY-MM-DD'), 'Austin, Texas');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Reading Festival', TO_DATE('2024-08-26', 'YYYY-MM-DD'), TO_DATE('2024-08-28', 'YYYY-MM-DD'), 'Reading, England');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Primavera Sound', TO_DATE('2024-06-02', 'YYYY-MM-DD'), TO_DATE('2024-06-05', 'YYYY-MM-DD'), 'Barcelona, Spain');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Bonnaroo Music & Arts Festival', TO_DATE('2024-06-16', 'YYYY-MM-DD'), TO_DATE('2024-06-19', 'YYYY-MM-DD'), 'Manchester, Tennessee');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Wireless Festival', TO_DATE('2024-07-01', 'YYYY-MM-DD'), TO_DATE('2024-07-03', 'YYYY-MM-DD'), 'London, England');

-- Inserting sample data into Artist table
INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Ed', 'Sheeran', 'Ed Sheeran', 'British');

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Robyn', 'Rihanna', 'Rihanna', 'Barbadian');

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Aubrey', 'Graham', 'Drake', 'Canadian');

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Taylor', 'Swift', 'Taylor Swift', 'American');

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Jacques', 'Webster II', 'Travis Scott', 'American');

-- Inserting sample data into Song table
INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Shape of You', TO_DATE('2017-01-06', 'YYYY-MM-DD'), INTERVAL '3:54' MINUTE TO SECOND, 1, 96);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Umbrella', TO_DATE('2007-03-29', 'YYYY-MM-DD'), INTERVAL '4:35' MINUTE TO SECOND, 1, 87);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Hotline Bling', TO_DATE('2015-07-31', 'YYYY-MM-DD'), INTERVAL '4:27' MINUTE TO SECOND, 2, 67);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Shake It Off', TO_DATE('2014-08-18', 'YYYY-MM-DD'), INTERVAL '3:39' MINUTE TO SECOND, 1, 160);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Sicko Mode', TO_DATE('2018-08-21', 'YYYY-MM-DD'), INTERVAL '5:12' MINUTE TO SECOND, 2, 155);

-- Inserting sample data into Performance table with hardcoded performance durations matching song lengths
INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES (1, 1, 1, 1, INTERVAL '3:54' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES (2, 2, 2, 1, INTERVAL '4:35' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES (3, 3, 3, 1, INTERVAL '4:27' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES (4, 4, 4, 1, INTERVAL '3:39' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES (5, 5, 5, 1, INTERVAL '5:12' MINUTE TO SECOND);
