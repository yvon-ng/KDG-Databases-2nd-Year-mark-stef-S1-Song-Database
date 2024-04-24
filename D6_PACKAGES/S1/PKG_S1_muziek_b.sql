-- body
CREATE OR REPLACE PACKAGE BODY "PKG_S1_MUZIEK"
AS
    --public funcs
    PROCEDURE "EMPTY_TABLES_S1" IS
    BEGIN
        Execute Immediate 'alter table Persons DISABLE constraint PERSON_COUNTRY_FK';
        Execute Immediate 'alter table Performances DISABLE constraint EVENT_FK';
        Execute Immediate 'alter table Performances DISABLE constraint ARTISTS_ALBUMS_FK';
        Execute Immediate 'alter table Songs DISABLE constraint GENRE_SONG_FK';
        Execute Immediate 'alter table reviews DISABLE constraint PERSON_REVIEW_FK';
        Execute Immediate 'alter table reviews DISABLE constraint SONG_REVIEW_FK';
        Execute Immediate 'alter table Performances DISABLE constraint SONGS_PERFORMANCE_FK';
        Execute Immediate 'alter table Artists DISABLE constraint ARTIST_NAT_FK';


        EXECUTE IMMEDIATE 'truncate table SONGS';
        EXECUTE IMMEDIATE 'truncate table ARTISTS';
        EXECUTE IMMEDIATE 'truncate table EVENTS';
        EXECUTE IMMEDIATE 'truncate table PERFORMANCES';

        COMMIT;
    END;

    PROCEDURE "BEWIJS_MILESTONE_M4_S1" IS
    BEGIN
        --fill events
        ADD_EVENT('SXSW Music Festival', TO_DATE('2024-03-11', 'YYYY-MM-DD'), TO_DATE('2024-03-20', 'YYYY-MM-DD'),
                  'Austin, Texas');
        ADD_EVENT('Reading Festival', TO_DATE('2024-08-26', 'YYYY-MM-DD'), TO_DATE('2024-08-28', 'YYYY-MM-DD'),
                  'Reading, England');
        ADD_EVENT('Primavera Sound', TO_DATE('2024-06-02', 'YYYY-MM-DD'), TO_DATE('2024-06-05', 'YYYY-MM-DD'),
                  'Barcelona, Spain');
        ADD_EVENT('Bonnaroo Music & Arts Festival', TO_DATE('2024-06-16', 'YYYY-MM-DD'),
                  TO_DATE('2024-06-19', 'YYYY-MM-DD'), 'Manchester, Tennessee');
        ADD_EVENT('Wireless Festival', TO_DATE('2024-07-01', 'YYYY-MM-DD'), TO_DATE('2024-07-03', 'YYYY-MM-DD'),
                  'London, England');

        --fill songs
        ADD_SONG('Shape of You',
                 TO_DATE('2017-01-06', 'YYYY-MM-DD'),
                 INTERVAL '0 00:03:54' DAY TO SECOND,
                 'Pop',
                 96);
        ADD_SONG('Umbrella',
                 TO_DATE('2007-03-29', 'YYYY-MM-DD'),
                 INTERVAL '0 00:04:35' DAY TO SECOND,
                 'Pop',
                 87);
        ADD_SONG('Hotline Bling',
                 TO_DATE('2015-07-31', 'YYYY-MM-DD'),
                 INTERVAL '0 00:04:27' DAY TO SECOND,
                 'Hip hop',
                 67);
        ADD_SONG('Shake It Off',
                 TO_DATE('2014-08-18', 'YYYY-MM-DD'),
                 INTERVAL '0 00:03:39' DAY TO SECOND,
                 'Pop',
                 160);
        ADD_SONG('Sicko Mode',
                 TO_DATE('2018-08-21', 'YYYY-MM-DD'),
                 INTERVAL '0 00:05:12' DAY TO SECOND,
                 'Hip Hop',
                 155);

        --fill artist
        ADD_ARTIST('Ed',
                   'Sheeran',
                   'Ed Sheeran',
                   'GB');
        ADD_ARTIST('Robyn',
                   'Rihanna',
                   'Rihanna',
                   'BB');
        ADD_ARTIST('Aubrey',
                   'Graham',
                   'Drake',
                   'CA');
        ADD_ARTIST('Taylor',
                   'Swift',
                   'Taylor Swift',
                   'US');
        ADD_ARTIST('Jacques',
                   'Webster II',
                   'Travis Scott',
                   'US');

        --fill performance
        ADD_PERFORMANCE(
                LOOKUP_ARTIST('Ed', 'Sheeran'),
                LOOKUP_SONG('Shape of You'),
                LOOKUP_EVENT('SXSW Music Festival', 'Austin, Texas'),
                1,
                INTERVAL '0 3:54:00' DAY TO SECOND
        );
        ADD_PERFORMANCE(LOOKUP_ARTIST('Robyn', 'Rihanna'), LOOKUP_SONG('Umbrella'),
                        LOOKUP_EVENT('Reading Festival', 'Reading, England'), 1, INTERVAL '0 4:35:00' DAY TO SECOND);
        ADD_PERFORMANCE(LOOKUP_ARTIST('Aubrey', 'Graham'), LOOKUP_SONG('Hotline Bling'),
                        LOOKUP_EVENT('Primavera Sound', 'Barcelona, Spain'), 0, INTERVAL '0 4:27:00' DAY TO SECOND);
        ADD_PERFORMANCE(LOOKUP_ARTIST('Taylor', 'Swift'), LOOKUP_SONG('Shake It Off'),
                        LOOKUP_EVENT('Bonnaroo Music & Arts Festival', 'Manchester, Tennessee'), 1,
                        INTERVAL '0 3:39:00' DAY TO SECOND);
        ADD_PERFORMANCE(LOOKUP_ARTIST('Jacques', 'Webster II'), LOOKUP_SONG('Sicko Mode'),
                        LOOKUP_EVENT('Wireless Festival', 'London, England'), 0, INTERVAL '0 5:12:00' DAY TO SECOND);
    EXCEPTION
        WHEN
            OTHERS THEN
            RAISE;
    END;
--helpers
    --add single item
    procedure "ADD_SONG"(p_title in varchar2,
                         p_releaseDate in date,
                         p_length in interval day to second,
                         p_genreName in varchar2,
                         p_bpm in number) IS
    BEGIN
        insert into SONGS(Title, releaseDate, length, genre_ID, bpm)
        values (p_title, p_releaseDate, p_length, PKG_S2_MUZIEK.LOOKUP_GENRE(p_genreName), p_bpm);
        commit;
    END;

    procedure ADD_ARTIST(p_name in varchar,
                         p_surname in varchar,
                         p_stage_name in varchar,
                         p_countryAbv in CHAR) is
    BEGIN
        INSERT INTO ARTISTS(NAME, SURNAME, STAGE_NAME, NATIONALITY)
        VALUES (p_name, p_surname, p_stage_name, PKG_S2_MUZIEK.LOOKUP_COUNTRY(p_countryAbv));
        commit;
    END;

    procedure ADD_EVENT(p_name IN VARCHAR2, p_start_date IN DATE, p_end_date IN DATE, p_location IN VARCHAR2) IS
    BEGIN
        insert into EVENTS (NAME, START_DATE, END_DATE, LOCATION)
        values (p_name, p_start_date, p_end_date, p_location);
        commit;
    END;

    procedure ADD_PERFORMANCE(p_artist_id IN NUMBER, p_song_id IN NUMBER, p_event_id IN NUMBER, p_is_ive IN NUMBER,
                              p_performance_duration IN INTERVAL DAY TO SECOND) IS
    BEGIN
        insert into PERFORMANCES (ARTIST_ID, SONG_ID, EVENT_ID, ISLIVE, PERFORMANCE_DURATION)
        values (p_artist_id, p_song_id, p_event_id, p_is_ive, p_performance_duration);
        commit;
    END;

    --lookups
    FUNCTION "LOOKUP_SONG"(p_title IN VARCHAR2) RETURN NUMBER IS
        v_song_id NUMBER;
    BEGIN
        SELECT SONG_ID
        INTO v_song_id
        FROM SONGS
        WHERE upper(TITLE) = upper(p_title);

        RETURN v_song_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;

    FUNCTION LOOKUP_ARTIST(p_name IN VARCHAR2, p_surname IN VARCHAR2) RETURN NUMBER IS
        v_artist_id NUMBER;
    BEGIN
        SELECT ARTIST_ID
        INTO v_artist_id
        FROM ARTISTS
        WHERE upper(NAME) = upper(p_name)
          AND upper(SURNAME) = upper(p_surname);

        RETURN v_artist_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;

    FUNCTION LOOKUP_EVENT(p_event_name IN VARCHAR,
                          p_event_location IN VARCHAR2) RETURN NUMBER IS
        v_event_id NUMBER;
    BEGIN
        SELECT EVENT_ID
        INTO v_event_id
        FROM EVENTS
        WHERE upper(LOCATION) = upper(p_event_location)
          AND NAME = p_event_name;

        RETURN v_event_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;

END PKG_S1_MUZIEK;