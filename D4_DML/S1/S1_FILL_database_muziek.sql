--songs
-- Inserting sample data into Song table
INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Shape of You', TO_DATE('2017-01-06', 'YYYY-MM-DD'),
        INTERVAL '3:54' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Pop'),
        96);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Umbrella', TO_DATE('2007-03-29', 'YYYY-MM-DD'),
        INTERVAL '4:35' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        87);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Hotline Bling', TO_DATE('2015-07-31', 'YYYY-MM-DD'),
        INTERVAL '4:27' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        67);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Shake It Off',
        TO_DATE('2014-08-18', 'YYYY-MM-DD'),
        INTERVAL '3:39' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Pop'),
        160);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Sicko Mode',
        TO_DATE('2018-08-21', 'YYYY-MM-DD'),
        INTERVAL '5:12' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        155);

--Events
INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('SXSW Music Festival', TO_DATE('2024-03-11', 'YYYY-MM-DD'), TO_DATE('2024-03-20', 'YYYY-MM-DD'),
        'Austin, Texas');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Reading Festival', TO_DATE('2024-08-26', 'YYYY-MM-DD'), TO_DATE('2024-08-28', 'YYYY-MM-DD'),
        'Reading, England');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Primavera Sound', TO_DATE('2024-06-02', 'YYYY-MM-DD'), TO_DATE('2024-06-05', 'YYYY-MM-DD'),
        'Barcelona, Spain');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Bonnaroo Music & Arts Festival', TO_DATE('2024-06-16', 'YYYY-MM-DD'), TO_DATE('2024-06-19', 'YYYY-MM-DD'),
        'Manchester, Tennessee');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Wireless Festival', TO_DATE('2024-07-01', 'YYYY-MM-DD'), TO_DATE('2024-07-03', 'YYYY-MM-DD'),
        'London, England');

--Artists
INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Ed', 'Sheeran', 'Ed Sheeran', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'GB'));

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Robyn', 'Rihanna', 'Rihanna', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'BB'));

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Aubrey', 'Graham', 'Drake', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'CA'));

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Taylor', 'Swift', 'Taylor Swift', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'US'));

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Jacques', 'Webster II', 'Travis Scott', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'US'));

commit;

-- Performances
INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Ed Sheeran'),
        (select SONG_ID from SONG where TITLES = 'Shape of You'),
        (select EVENT_ID from EVENT where NAMES = 'SXSW Music Festival'),
        1,
        INTERVAL '3:54' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Rihanna'),
        (select SONG_ID from SONG where TITLES = 'Umbrella'),
        (select EVENT_ID from EVENT where NAMES = 'Reading Festival'),
        1,
        INTERVAL '4:35' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Drake'),
        (select SONG_ID from SONG where TITLES = 'Hotline Bling'),
        (select EVENT_ID from EVENT where NAMES = 'Primavera Sound'),
        0,
        INTERVAL '4:27' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Taylor Swift'),
        (select SONG_ID from SONG where TITLES = 'Shake It Off'),
        (select EVENT_ID from EVENT where NAMES = 'Bonnaroo Music & Arts Festival'),
        1,
        INTERVAL '3:39' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Travis Scott'),
        (select SONG_ID from SONG where TITLES = 'Sicko Mode'),
        (select EVENT_ID from EVENT where NAMES = 'Wireless Festival'),
        0,
        INTERVAL '5:12' MINUTE TO SECOND);

commit;