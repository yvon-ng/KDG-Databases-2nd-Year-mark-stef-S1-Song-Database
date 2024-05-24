CREATE OR REPLACE PACKAGE BODY "PKG_SAMEN_MUZIEK"
AS
    -- GLOBAL VARIBALES
    TYPE string_array IS VARRAY(100) OF VARCHAR2(100);
    TYPE type_table_ids IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
    g_counter NUMBER := 0; -- Package-level counter variable

    songs string_array := string_array('Shape of You', 'Umbrella', 'Hotline Bling', 'Shake It Off',
                                       'Sicko Mode', 'Dance with me', 'Blackout', 'Cherry blossoms',
                                       'as it was', 'Babydoll', 'Blinding Lights', 'Levitating',
                                       'Good 4 U', 'Watermelon Sugar', 'Savage Love', 'Bad Guy',
                                       'Senorita', 'Blame It on the Boogie', 'Dont Start Now', 'Circles'
        );

    first_names string_array := string_array('Ed', 'Robyn', 'Aubrey', 'Taylor',
                                             'Jacques', 'Will', 'Bruno', 'Mac',
                                             'Katheryn', 'Amethyst', 'Abel', 'Dua',
                                             'Olivia', 'Harry', 'Jason', 'Billie',
                                             'Shawn', 'Michael', 'Dua', 'Post'
        );
    surnames string_array := string_array('Sheeran', 'Fenty', 'Graham', 'Swift',
                                          'Webster II', 'Smith', 'Mars', 'Miller',
                                          'Hudson', 'Kelly', 'Tesfaye', 'Lipa',
                                          'Rodrigo', 'Styles', 'Derulo', 'Eilish'
        );

    stage_names string_array := string_array('Ed Sheeran', 'Rihanna', 'Drake', 'Taylor Swift',
                                             'Travis Scott', 'Will Smith', 'Bruno Mars', 'Mac Miller',
                                             'Katy Perry', 'Iggy Azalea', 'Ariana Grande', 'Justin Bieber',
                                             'Dua Lipa', 'The Weeknd', 'Beyoncé', 'Adele'
        );

    event_names string_array := string_array('SXSW Music Festival', 'Reading Festival', 'Primavera Sound',
                                             'Bonnaroo Music & Arts Festival',
                                             'Wireless Festival', 'Coachella', 'Tomorrowland', 'Burning Man',
                                             'Primavera Sound', 'Ultra Music Festival'
        );

    event_locations string_array := string_array('Austin, Texas', 'Reading, England', 'Barcelona, Spain',
                                                 'Manchester, Tennessee',
                                                 'London, England', 'Indio, California', 'Boom',
                                                 'Black Rock City, Nevada',
                                                 'Barcelona', 'Miami, Florida',
                                                 'Pilton, England', 'Chicago, Illinois', 'Las Vegas, Nevada'
        );

    dj_names string_array := string_array('Marshmello', 'Tiesto', 'Calvin Harris', 'David Guetta', 'Deadmau5', 'Avicii',
                                          'Skrillex', 'Martin Garrix', 'Armin van Buuren', 'Diplo', 'Zedd',
                                          'Steve Aoki', 'DJ Snake', 'Hardwell', 'Afrojack', 'Axwell Ingrosso',
                                          'Kaskade Dillon Francis', 'Eric Prydz', 'Above & Beyond', 'Alan Walker',
                                          'Don Diablo',
                                          'The Chainsmokers', 'Kygo', 'Oliver Heldens',
                                          'Nicky Romero', 'Alesso', 'Galantis', 'R3HAB', 'Nervo');


    --RANDOM DATA FUNCTIONS
    FUNCTION random_number(p_min IN NUMBER, p_max IN NUMBER)
        RETURN NUMBER AS
    BEGIN
        RETURN TRUNC(dbms_random.value(p_min, p_max));
    END;

    FUNCTION random_date(p_start_date IN DATE, p_end_date IN DATE)
        RETURN DATE AS
        v_random_days NUMBER;
    BEGIN
        v_random_days := TRUNC(dbms_random.value(0, ABS(p_end_date - p_start_date)));
        RETURN p_start_date + v_random_days;
    END;

    FUNCTION generate_random_timestamp(
        p_min_timestamp TIMESTAMP DEFAULT NULL
    ) RETURN TIMESTAMP IS
        v_max_timestamp  TIMESTAMP := SYSTIMESTAMP;
        v_random_seconds NUMBER;
        v_min_seconds    NUMBER;
    BEGIN
        IF p_min_timestamp IS NOT NULL THEN
            v_min_seconds := EXTRACT(DAY FROM p_min_timestamp) * 86400 +
                             EXTRACT(HOUR FROM p_min_timestamp) * 3600 +
                             EXTRACT(MINUTE FROM p_min_timestamp) * 60 +
                             EXTRACT(SECOND FROM p_min_timestamp);
        ELSE
            v_min_seconds := 0;
        END IF;

        v_random_seconds := DBMS_RANDOM.VALUE(v_min_seconds, EXTRACT(DAY FROM v_max_timestamp) * 86400 +
                                                             EXTRACT(HOUR FROM v_max_timestamp) * 3600 +
                                                             EXTRACT(MINUTE FROM v_max_timestamp) * 60 +
                                                             EXTRACT(SECOND FROM v_max_timestamp));

        RETURN SYSTIMESTAMP - INTERVAL '1' SECOND * v_random_seconds;
    END generate_random_timestamp;

    FUNCTION generate_random_interval(max_minutes IN NUMBER, max_seconds IN NUMBER)
        RETURN INTERVAL DAY TO SECOND
        IS
        random_minutes NUMBER;
        random_seconds NUMBER;
    BEGIN
        random_minutes := random_number(0, max_minutes);
        random_seconds := random_number(0, max_seconds);

        -- Construct the interval using the random values
        RETURN NUMTODSINTERVAL(random_minutes, 'MINUTE') + NUMTODSINTERVAL(random_seconds, 'SECOND');
    END generate_random_interval;

    FUNCTION timestamp_diff(a TIMESTAMP, b TIMESTAMP)
        RETURN NUMBER IS
    BEGIN
        RETURN EXTRACT(DAY FROM (a - b)) * 24 * 60 * 60 +
               EXTRACT(HOUR FROM (a - b)) * 60 * 60 +
               EXTRACT(MINUTE FROM (a - b)) * 60 +
               EXTRACT(SECOND FROM (a - b));
    END;

    FUNCTION get_random_combination(stringArray IN string_array)
        RETURN VARCHAR2
        IS
        random_index NUMBER;
        random_song  VARCHAR2(255);
    BEGIN
        random_index := TRUNC(random_number(1, stringArray.COUNT + 1));
        g_counter := g_counter + 1;

--         random_song := stringArray(random_index) || random_number(0, 1000000);
        -- om min 40MB te verkrijgen heb ik de waarde 2 keer achter elkaar geplaats
        random_song := stringArray(random_index) || g_counter || ' ' || stringArray(random_index) || g_counter;
        RETURN random_song;
    END;

    FUNCTION get_random_genre_id RETURN NUMBER IS
        v_random_genre_id NUMBER;
    BEGIN
        SELECT GENRE_ID
        INTO v_random_genre_id
        FROM (SELECT GENRE_ID
              FROM GENRES
              ORDER BY DBMS_RANDOM.VALUE)
        WHERE ROWNUM = 1;

        RETURN v_random_genre_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END get_random_genre_id;

    FUNCTION get_random_nationality
        RETURN NUMBER
        IS
        v_first_primary_key NUMBER;
        v_last_primary_key  NUMBER;
    BEGIN
        SELECT MIN(COUNTRY_ID), MAX(COUNTRY_ID) INTO v_first_primary_key, v_last_primary_key FROM COUNTRIES;
        RETURN random_number(v_first_primary_key, v_last_primary_key);
    END;

    --S1
    --Functions to generate Random rows (one by one)
    PROCEDURE generateRandomSongs(p_amount IN NUMBER)
        IS
        v_counter             NUMBER := 0;
        v_random_title        VARCHAR2(255);
        v_random_release_date DATE;
        v_random_length       INTERVAL DAY TO SECOND;
        v_random_genre        NUMBER;
        v_random_bpm          NUMBER;
        v_start_time          TIMESTAMP;
        v_end_time            TIMESTAMP;
    BEGIN
        v_start_time := systimestamp;
        WHILE v_counter < p_amount
            LOOP
                --inserten appart plaatsen, while loop behouden, waarbij record generate 2 loops, for all, eerst generen dan instoppen in een collection en dan alles inserten
                v_random_title := get_random_combination(songs);
                v_random_release_date := random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
                                                     TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_length :=
                        generate_random_interval(random_number(0, 60), random_number(0, 60));
                v_random_genre := get_random_genre_id();
                v_random_bpm := random_number(0, 999);

                INSERT INTO SONGS (TITLE, RELEASEDATE, LENGTH, GENRE_ID, BPM)
                VALUES (v_random_title, v_random_release_date, v_random_length,
                        v_random_genre, v_random_bpm);
                v_counter := v_counter + 1;
            END LOOP;
        COMMIT;
        v_end_time := systimestamp;
        DBMS_OUTPUT.PUT_LINE('Procedure "generateRandomSongs(' || p_amount || ')" heeft "' || p_amount ||
                             '" aantal records toegevoegd in "' || timestamp_diff(v_end_time, v_start_time) || '" ms');
    END;

    PROCEDURE generateRandomArtists(p_amount IN NUMBER)
        IS
        v_counter            NUMBER := 0;
        v_random_name        VARCHAR2(255);
        v_random_surname     VARCHAR2(255);
        v_random_stage_name  VARCHAR2(255);
        v_random_nationality NUMBER;
        v_start_time         TIMESTAMP;
        v_end_time           TIMESTAMP;
    BEGIN
        v_start_time := systimestamp;
        WHILE v_counter < p_amount
            LOOP
                v_random_name := get_random_combination(first_names);
                v_random_surname := get_random_combination(surnames);
                v_random_stage_name := get_random_combination(stage_names);
                v_random_nationality := get_random_nationality();

                INSERT INTO ARTISTS (NAME, SURNAME, STAGE_NAME, NATIONALITY)
                VALUES (v_random_name, v_random_surname, v_random_stage_name, v_random_nationality);
                v_counter := v_counter + 1;
            END LOOP;
        COMMIT;
        v_end_time := systimestamp;
        DBMS_OUTPUT.PUT_LINE('Procedure "generateRandomArtists(' || p_amount || ')" heeft "' || p_amount ||
                             '" aantal records toegevoegd in "' || timestamp_diff(v_end_time, v_start_time) || '" ms');
    END;

    PROCEDURE generateRandomEvents(p_amount IN NUMBER)
        IS
        v_counter           NUMBER := 0;
        v_random_name       VARCHAR2(255);
        v_random_start_date DATE;
        v_random_end_date   DATE;
        v_random_location   VARCHAR2(255);
        v_start_time        TIMESTAMP;
        v_end_time          TIMESTAMP;
    BEGIN
        v_start_time := systimestamp;
        WHILE v_counter < p_amount
            LOOP
                v_random_name := get_random_combination(event_names);
                v_random_start_date := random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
                                                   TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_end_date := random_date(v_random_start_date, TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_location := get_random_combination(event_locations);

                INSERT INTO EVENTS (NAME, START_DATE, END_DATE, LOCATION)
                VALUES (v_random_name, v_random_start_date, v_random_end_date, v_random_location);
                v_counter := v_counter + 1;
            END LOOP;
        COMMIT;
        v_end_time := systimestamp;
        DBMS_OUTPUT.PUT_LINE('Procedure "generateRandomEvents(' || p_amount || ')" heeft "' || p_amount ||
                             '" aantal records toegevoegd in "' || timestamp_diff(v_end_time, v_start_time) || '" ms');
    END;

    PROCEDURE generateRandomPerformances(p_amount IN NUMBER)
        IS
        v_counter              NUMBER := 0;
        v_artist               NUMBER;
        v_song                 NUMBER;
        v_event                NUMBER;
        v_isLive               NUMBER;
        v_performance_duration INTERVAL DAY TO SECOND;
        v_dj                   VARCHAR(255);
        v_collaborator         VARCHAR(255);
        v_existing_performance NUMBER;
        v_start_time           TIMESTAMP;
        v_end_time             TIMESTAMP;
        v_artist_ids           type_table_ids;
        v_song_ids             type_table_ids;
        v_event_ids            type_table_ids;
    BEGIN
        v_start_time := systimestamp;

        SELECT ARTIST_ID BULK COLLECT INTO v_artist_ids FROM ARTISTS;
        SELECT SONG_ID BULK COLLECT INTO v_song_ids FROM SONGS;
        SELECT EVENT_ID BULK COLLECT INTO v_event_ids FROM EVENTS;

        WHILE v_counter < p_amount
            LOOP
                v_artist := v_artist_ids(random_number(1, v_artist_ids.COUNT));
                v_song := v_song_ids(random_number(1, v_song_ids.COUNT));
                v_event := v_event_ids(random_number(1, v_event_ids.COUNT));
                v_isLive := random_number(0, 2);
                v_performance_duration := generate_random_interval(60, 60);
                v_dj := get_random_combination(dj_names);
                v_collaborator := get_random_combination(stage_names);

                -- Check if performance already exists
                SELECT COUNT(*)
                INTO v_existing_performance
                FROM PERFORMANCES
                WHERE ARTIST_ID = v_artist
                  AND SONG_ID = v_song
                  AND EVENT_ID = v_event;

                -- if not insert performance
                IF v_existing_performance = 0 THEN
                    INSERT
                    INTO PERFORMANCES (ARTIST_ID, SONG_ID, EVENT_ID, ISLIVE, PERFORMANCE_DURATION, DJ, COLLABORATOR)
                    VALUES (v_artist, v_song, v_event, v_isLive, v_performance_duration, v_dj, v_collaborator);
                ELSE
                    -- (not implemented instead did recursion) if it does, take a random part (one of the id's) of the composite key and regenerate it
                    generateRandomPerformances(1);
                END IF;
                v_counter := v_counter + 1;
            END LOOP;
        COMMIT;
        v_end_time := systimestamp;
        DBMS_OUTPUT.PUT_LINE('Procedure "generateRandomPerformances(' || p_amount || ')" heeft "' || p_amount ||
                             '" aantal records toegevoegd in "' || timestamp_diff(v_end_time, v_start_time) || '" ms');
    END;

    --Functions to generate BULK Random rows
    PROCEDURE generateRandomSongs_bulk(p_amount IN NUMBER)
        IS
        TYPE song IS RECORD
                     (
                         title        VARCHAR2(255),
                         release_date DATE,
                         length       INTERVAL DAY TO SECOND,
                         genre_id     NUMBER,
                         bpm          NUMBER
                     );
        TYPE song_table IS TABLE OF song;
        v_songs               song_table := song_table();
        v_counter             NUMBER     := 0;
        v_random_title        VARCHAR2(255);
        v_random_release_date DATE;
        v_random_length       INTERVAL DAY TO SECOND;
        v_random_genre        NUMBER;
        v_random_bpm          NUMBER;
        v_start_time          TIMESTAMP;
        v_end_time            TIMESTAMP;
        v_genre_ids           type_table_ids;
    BEGIN
        v_start_time := systimestamp;

        SELECT GENRE_ID BULK COLLECT INTO v_genre_ids FROM GENRES;

        WHILE v_counter < p_amount
            LOOP
                --inserten appart plaatsen, while loop behouden, waarbij record generate 2 loops, for all, eerst generen dan instoppen in een collection en dan alles inserten
                v_random_title := get_random_combination(songs);
                v_random_release_date := random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
                                                     TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_length :=
                        generate_random_interval(random_number(0, 60), random_number(0, 60));
                v_random_genre := v_genre_ids(random_number(1, v_genre_ids.COUNT));
                v_random_bpm := random_number(0, 999);

                v_songs.EXTEND;
                v_songs(v_counter + 1) :=
                        song(v_random_title, v_random_release_date, v_random_length, v_random_genre, v_random_bpm);

                v_counter := v_counter + 1;
            END LOOP;

        FORALL i IN v_songs.FIRST .. v_songs.LAST
            INSERT INTO SONGS (TITLE, RELEASEDATE, LENGTH, GENRE_ID, BPM)
            VALUES (v_songs(i).title, v_songs(i).release_date, v_songs(i).length, v_songs(i).genre_id, v_songs(i).bpm);


        COMMIT;
        v_end_time := systimestamp;
        DBMS_OUTPUT.PUT_LINE('Procedure "generateRandomSongs_bulk(' || p_amount || ')" heeft "' || p_amount ||
                             '" aantal records toegevoegd in "' || timestamp_diff(v_end_time, v_start_time) || '" ms');
    END;

    PROCEDURE generateRandomArtists_bulk(p_amount IN NUMBER)
        IS
        TYPE artist IS RECORD
                       (
                           name        VARCHAR2(255),
                           surname     VARCHAR2(255),
                           stage_name  VARCHAR2(255),
                           nationality NUMBER
                       );
        TYPE artist_table IS TABLE OF artist;
        v_artists            artist_table := artist_table();
        v_counter            NUMBER       := 0;
        v_random_name        VARCHAR2(255);
        v_random_surname     VARCHAR2(255);
        v_random_stage_name  VARCHAR2(255);
        v_random_nationality NUMBER;
        v_start_time         TIMESTAMP;
        v_end_time           TIMESTAMP;
    BEGIN
        v_start_time := systimestamp;
        WHILE v_counter < p_amount
            LOOP
                v_random_name := get_random_combination(first_names);
                v_random_surname := get_random_combination(surnames);
                v_random_stage_name := get_random_combination(stage_names);
                v_random_nationality := get_random_nationality();

                v_artists.EXTEND;
                v_artists(v_counter + 1) :=
                        artist(v_random_name, v_random_surname, v_random_stage_name, v_random_nationality);

                v_counter := v_counter + 1;
            END LOOP;

        FORALL i IN v_artists.FIRST .. v_artists.LAST
            INSERT INTO ARTISTS (NAME, SURNAME, STAGE_NAME, NATIONALITY)
            VALUES (v_artists(i).name, v_artists(i).surname, v_artists(i).stage_name, v_artists(i).nationality);
        COMMIT;
        v_end_time := systimestamp;
        DBMS_OUTPUT.PUT_LINE('Procedure "generateRandomArtists_bulk(' || p_amount || ')" heeft "' || p_amount ||
                             '" aantal records toegevoegd in "' || timestamp_diff(v_end_time, v_start_time) || '" ms');
    END;

    PROCEDURE generateRandomEvents_bulk(p_amount IN NUMBER)
        IS
        TYPE event IS RECORD
                      (
                          name       VARCHAR2(255),
                          start_date DATE,
                          end_date   DATE,
                          location   VARCHAR2(255)
                      );
        TYPE event_table IS TABLE OF event;
        v_events            event_table := event_table();
        v_counter           NUMBER      := 0;
        v_random_name       VARCHAR2(255);
        v_random_start_date DATE;
        v_random_end_date   DATE;
        v_random_location   VARCHAR2(255);
        v_start_time        TIMESTAMP;
        v_end_time          TIMESTAMP;
    BEGIN
        v_start_time := systimestamp;
        WHILE v_counter < p_amount
            LOOP
                v_random_name := get_random_combination(event_names);
                v_random_start_date := random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
                                                   TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_end_date := random_date(v_random_start_date, TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_location := get_random_combination(event_locations);

                v_events.EXTEND;
                v_events(v_counter + 1) :=
                        event(v_random_name, v_random_start_date, v_random_end_date, v_random_location);

                v_counter := v_counter + 1;
            END LOOP;

        FORALL i IN v_events.FIRST .. v_events.LAST
            INSERT INTO EVENTS (NAME, START_DATE, END_DATE, LOCATION)
            VALUES (v_events(i).name, v_events(i).start_date, v_events(i).end_date, v_events(i).location);

        COMMIT;
        v_end_time := systimestamp;
        DBMS_OUTPUT.PUT_LINE('Procedure "generateRandomEvents_bulk(' || p_amount || ')" heeft "' || p_amount ||
                             '" aantal records toegevoegd in "' || timestamp_diff(v_end_time, v_start_time) || '" ms');
    END;

    PROCEDURE generateRandomPerformances_bulk(p_amount IN NUMBER)
        IS
        TYPE performance IS RECORD
                            (
                                artist               NUMBER,
                                song                 NUMBER,
                                event                NUMBER,
                                isLive               NUMBER,
                                performance_duration INTERVAL DAY TO SECOND,
                                dj                   VARCHAR(255),
                                collaborator         VARCHAR2(255)
                            );
        TYPE performance_table IS TABLE OF performance;
        v_performances         performance_table := performance_table();
        v_counter              NUMBER            := 0;
        v_artist               NUMBER;
        v_song                 NUMBER;
        v_event                NUMBER;
        v_isLive               NUMBER;
        v_performance_duration INTERVAL DAY TO SECOND;
        v_dj                   VARCHAR2(255);
        v_collaborator         VARCHAR2(255);
        v_artist_ids           type_table_ids;
        v_song_ids             type_table_ids;
        v_event_ids            type_table_ids;
        v_start_time           TIMESTAMP;
        v_end_time             TIMESTAMP;
    BEGIN
        v_start_time := systimestamp;

        SELECT ARTIST_ID BULK COLLECT INTO v_artist_ids FROM ARTISTS;
        SELECT SONG_ID BULK COLLECT INTO v_song_ids FROM SONGS;
        SELECT EVENT_ID BULK COLLECT INTO v_event_ids FROM EVENTS;
        WHILE v_counter < p_amount
            LOOP
                FOR i IN 1 .. v_artist_ids.COUNT
                    LOOP
                        IF v_counter >= p_amount THEN
                            EXIT;
                        END IF;
                        v_artist := v_artist_ids(i);
                        FOR j IN 1 .. v_song_ids.COUNT
                            LOOP
                                IF v_counter >= p_amount THEN
                                    EXIT;
                                END IF;
                                v_song := v_song_ids(j);
                                FOR k IN 1 .. v_event_ids.COUNT
                                    LOOP
                                        IF v_counter >= p_amount THEN
                                            EXIT;
                                        END IF;
                                        v_event := v_event_ids(k);
                                        v_isLive := random_number(0, 2);
                                        v_performance_duration := generate_random_interval(60, 60);
                                        v_dj := get_random_combination(dj_names);
                                        v_collaborator := get_random_combination(stage_names);
                                        v_performances.EXTEND;

                                        v_performances(v_counter + 1) :=
                                                performance(v_artist, v_song, v_event, v_isLive,
                                                            v_performance_duration, v_dj, v_collaborator);
                                        v_counter := v_counter + 1;
                                    END LOOP;
                            END LOOP;
                    END LOOP;
            END LOOP;

        FORALL i IN v_performances.FIRST .. v_performances.LAST
            INSERT INTO PERFORMANCES (ARTIST_ID, SONG_ID, EVENT_ID, ISLIVE, PERFORMANCE_DURATION, DJ, COLLABORATOR)
            VALUES (v_performances(i).artist, v_performances(i).song, v_performances(i).event, v_performances(i).isLive,
                    v_performances(i).performance_duration, v_performances(i).dj, v_performances(i).collaborator);

        COMMIT;
        v_end_time := systimestamp;
        DBMS_OUTPUT.PUT_LINE('Procedure "generateRandomPerformances_bulk(' || p_amount || ')" heeft "' || p_amount ||
                             '" aantal records toegevoegd in "' || timestamp_diff(v_end_time, v_start_time) || '" ms');
    END;

    --milestone proof procedures
    PROCEDURE bewijs_m5_S1
        IS
    BEGIN
        generateRandomSongs(3000);
        generateRandomArtists(3000);
        generateRandomEvents(3000);
        generateRandomPerformances(40000);
    END;

    PROCEDURE bewijs_m7_S1(p_is_bulk_inserts NUMBER DEFAULT 1)
        IS
        v_is_bulk_inserts           NUMBER := p_is_bulk_inserts;
        v_start_time_single_inserts TIMESTAMP;
        v_end_time_single_inserts   TIMESTAMP;
        v_start_time_bulk_inserts   TIMESTAMP;
        v_end_time_bulk_inserts     TIMESTAMP;
    BEGIN
        PROJECT.PKG_S1_MUZIEK.EMPTY_TABLES_S1();
        PROJECT.PKG_S2_MUZIEK.EMPTY_TABLES_S2();
        PROJECT.PKG_SAMEN2_MUZIEK.BEWIJS_M5_S2;

        IF v_is_bulk_inserts = 0 THEN
            -- if param is false then do single inserts
            v_start_time_single_inserts := systimestamp;
            generateRandomSongs(3000);
            generateRandomArtists(3000);
            generateRandomEvents(3000);
            generateRandomPerformances(40000);
            v_end_time_single_inserts := systimestamp;
            DBMS_OUTPUT.PUT_LINE('Procedure "bewijs_m7_S1(' || p_is_bulk_inserts || ')" heeft met SINGLE INSERTS "' ||
                                 timestamp_diff(v_end_time_single_inserts, v_start_time_single_inserts) ||
                                 '" ms geduurd');
        ELSE
            --if true then do bulk inserts
            v_start_time_bulk_inserts := systimestamp;
            generateRandomSongs_bulk(3000);
            generateRandomArtists_bulk(3000);
            generateRandomEvents_bulk(3000);
            generateRandomPerformances_bulk(400000);
            v_end_time_bulk_inserts := systimestamp;
            DBMS_OUTPUT.PUT_LINE('Procedure "bewijs_m7_S1(' || p_is_bulk_inserts || ')" heeft met BULK INSERTS "' ||
                                 timestamp_diff(v_end_time_bulk_inserts, v_start_time_bulk_inserts) ||
                                 '" ms geduurd');
        END IF;
    END;

END "PKG_SAMEN_MUZIEK";