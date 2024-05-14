CREATE OR REPLACE PACKAGE BODY "PKG_SAMEN_MUZIEK"
AS
    songs string_array := string_array('Shape of You', 'Umbrella', 'Hotline Bling', 'Shake It Off',
                                       'Sicko Mode', 'Dance with me', 'Blackout', 'Cherry blossoms',
                                       'as it was', 'Babydoll');
    first_names string_array := string_array('Ed', 'Robyn ', 'Aubrey', 'Taylor',
                                             'Jacques ', 'Will', 'Bruno', 'Mac',
                                             'Katheryn ', 'Amethyst');
    surnames string_array := string_array('Sheeran', 'Fenty', 'Graham', 'Swift',
                                          'Webster II', 'Smith', 'Mars', 'Miller',
                                          'Hudson', 'Kelly');
    stage_names string_array := string_array('Ed Sheeran', 'Rihanna', 'Drake', 'Taylor Swift',
                                             'Travis Scott', 'Will Smith', 'Bruno Mars', 'Mac Miller',
                                             'Katy Perry', 'Iggy Azalea');
    event_names string_array := string_array('SXSW Music Festival', 'Reading Festival', 'Primavera Sound',
                                             'Bonnaroo Music & Arts Festival',
                                             'Wireless Festival', 'Coachella', 'Tomorrowland', 'Burning Man',
                                             'Primavera Sound', 'Ultra Music Festival');
    event_locations string_array := string_array('Austin, Texas', 'Reading, England', 'Barcelona, Spain',
                                                 'Manchester, Tennessee',
                                                 'London, England', 'Indio, California', 'Boom',
                                                 'Black Rock City, Nevada',
                                                 'Barcelona', 'Miami, Florida');

    --S1
    FUNCTION generate_random_number(min_value IN NUMBER, max_value IN NUMBER)
        RETURN NUMBER
        IS
        random_num NUMBER;
    BEGIN
        random_num := DBMS_RANDOM.VALUE(min_value, max_value);
        random_num := ROUND(random_num);
        RETURN random_num;
    END generate_random_number;

    FUNCTION generate_random_date(start_date IN DATE, end_date IN DATE)
        RETURN DATE
        IS
        random_days NUMBER;
        random_date DATE;
    BEGIN
        random_days := generate_random_number(0, end_date - start_date); --TODO kijk na of het werkt
        random_date := start_date + random_days;

        RETURN random_date;
    END;

    FUNCTION get_random_song(songs IN string_array) --TODO wordt nergens gebruikt?, vanwege get_random_combinatie. Maar staat in de Milestone beschrijving
        RETURN VARCHAR2
        IS
        random_index NUMBER;
    BEGIN
        random_index := TRUNC(generate_random_number(1, songs.COUNT + 1));
        RETURN songs(random_index);
    END;

    FUNCTION get_random_combination(stringArray IN string_array)
        RETURN VARCHAR2
        IS
        random_index NUMBER;
        random_song  VARCHAR2;
    BEGIN
        random_index := TRUNC(generate_random_number(1, stringArray.COUNT + 1));
        random_song := stringArray(random_index) || generate_random_number(0, 10000);
        RETURN random_song;
    END;

    FUNCTION get_random_id_from_table(p_table_name IN VARCHAR, p_identity_column IN VARCHAR)
        RETURN NUMBER
        IS
        v_first_primary_key NUMBER;
        v_last_primary_key  NUMBER;
    BEGIN
        EXECUTE IMMEDIATE 'SELECT MIN(' || p_identity_column || '), MAX(' || p_identity_column || ') INTO ' ||
                          v_first_primary_key || ', ' || v_last_primary_key || ' FROM ' || p_table_name || ';';
        --TODO kijk na of het werkt
--         SELECT MIN(GENRE_ID), MAX(GENRE_ID) INTO v_first_primary_key, v_last_primary_key FROM GENRES;
        RETURN generate_random_number(v_first_primary_key, v_last_primary_key);
    END;

    FUNCTION get_random_nationality
        RETURN NUMBER
        IS
        v_first_primary_key NUMBER;
        v_last_primary_key  NUMBER;
    BEGIN
        SELECT MIN(COUNTRY_ID), MAX(COUNTRY_ID) INTO v_first_primary_key, v_last_primary_key FROM COUNTRIES;
        RETURN generate_random_number(v_first_primary_key, v_last_primary_key);
    END;

    FUNCTION generate_random_interval(max_minutes IN NUMBER, max_seconds IN NUMBER)
        RETURN INTERVAL DAY TO SECOND
        IS
        random_minutes NUMBER;
        random_seconds NUMBER;
    BEGIN
        random_minutes := generate_random_number(0, max_minutes);
        random_seconds := generate_random_number(0, max_seconds);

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

    PROCEDURE generateRandomSongs(p_amount IN NUMBER)
        IS
        v_counter             NUMBER := 0;
        v_random_title        VARCHAR2;
        v_random_release_date DATE;
        v_random_length       INTERVAL DAY TO SECOND;
        v_random_genre        NUMBER;
        v_random_bpm          NUMBER;
    BEGIN
        WHILE v_counter < p_amount
            LOOP
                v_random_title := get_random_combination(songs);
                v_random_release_date := generate_random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
                                                              TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_length :=
                        generate_random_interval(generate_random_number(0, 60), generate_random_number(0, 60));
                v_random_genre := get_random_id_from_table('GENRES', 'GENRE_ID');
                v_random_bpm := generate_random_number(0, 999);

                INSERT INTO SONGS (TITLE, RELEASEDATE, LENGTH, GENRE_ID, BPM)
                VALUES (v_random_title, v_random_release_date, v_random_length,
                        v_random_genre, v_random_bpm);

                v_counter := v_counter + 1;
            END LOOP;
    END;

    PROCEDURE
        generateRandomArtists(p_amount IN NUMBER)
        IS
        v_counter            NUMBER := 0;
        v_random_name        VARCHAR2;
        v_random_surname     VARCHAR2;
        v_random_stage_name  VARCHAR2;
        v_random_nationality VARCHAR2;
    BEGIN
        WHILE v_counter < p_amount
            LOOP
                v_random_name := get_random_combination(first_names); --TODO CHECK NA
                v_random_surname := get_random_combination(surnames);
                v_random_stage_name := get_random_combination(stage_names);
                v_random_nationality := get_random_nationality();

                INSERT INTO ARTISTS (NAME, SURNAME, STAGE_NAME, NATIONALITY)
                VALUES (v_random_name, v_random_surname, v_random_stage_name, v_random_nationality);
                v_counter := v_counter + 1;
            END LOOP;
    END;

    PROCEDURE
        generateRandomEvents(p_amount IN NUMBER)
        IS
        v_counter           NUMBER := 0;
        v_random_name       VARCHAR2;
        v_random_start_date DATE;
        v_random_end_date   DATE;
        v_random_location   VARCHAR2;

    BEGIN
        WHILE v_counter < p_amount
            LOOP
                v_random_name := get_random_combination(event_names); --TODO CHECK NA
                v_random_start_date := generate_random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
                                                            TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_end_date := v_random_start_date + generate_random_number(1, 5);
                v_random_location := get_random_combination(event_locations);

                INSERT INTO EVENTS (NAME, START_DATE, END_DATE, LOCATION)
                VALUES (v_random_name, v_random_start_date, v_random_start_date, v_random_location);
                v_counter := v_counter + 1;
            END LOOP;
    END;

    PROCEDURE
        generateRandomPerformances(p_amount IN NUMBER)
        IS
        v_counter              NUMBER := 0;
        v_artist               NUMBER;
        v_song                 NUMBER;
        v_event                NUMBER;
        v_isLive               NUMBER;
        v_performance_duration INTERVAL DAY TO SECOND;
        v_existing_performance NUMBER;
        v_random_id_part       NUMBER;

    BEGIN
        WHILE v_counter < p_amount
            LOOP
                v_artist := get_random_id_from_table('ARTISTS', 'ARTIST_ID');
                v_song := get_random_id_from_table('SONGS', 'SONG_ID');
                v_event := get_random_id_from_table('EVENTS', 'EVENT_ID');
                v_isLive := generate_random_number(0, 1);
                v_performance_duration := generate_random_interval(60, 60);

                -- Check if performance already exists
                SELECT COUNT(*)
                INTO v_existing_performance
                FROM PERFORMANCES
                WHERE ARTIST_ID = v_artist
                  AND SONG_ID = v_song
                  AND EVENT_ID = v_event;

                -- if not insert performance
                IF v_existing_performance = 0 THEN
                    INSERT INTO PERFORMANCES (ARTIST_ID, SONG_ID, EVENT_ID, ISLIVE, PERFORMANCE_DURATION)
                    VALUES (v_artist, v_song, v_event, v_isLive, v_performance_duration);
                ELSE
                    -- if it does, take a random part (one of the id's) of the composite key and regenerate it
                    v_random_id_part := generate_random_number(1, 3);
                    IF v_random_id_part = 1 THEN
                        v_artist := get_random_id_from_table('ARTISTS', 'ARTIST_ID');
                    ELSIF v_random_id_part = 2 THEN
                        v_song := get_random_id_from_table('SONGS', 'SONG_ID');
                    ELSE
                        v_event := get_random_id_from_table('EVENTS', 'EVENT_ID');
                    END IF;

                    -- insert regenerated performance
                    INSERT INTO PERFORMANCES (ARTIST_ID, SONG_ID, EVENT_ID, ISLIVE, PERFORMANCE_DURATION)
                    VALUES (v_artist, v_song, v_event, v_isLive, v_performance_duration);
                END IF;
                v_counter := v_counter + 1;
            END LOOP;

    END;

    PROCEDURE
        bewijs_milestone_5_S1(p_amount_songs IN NUMBER, p_amount_artists IN NUMBER, p_amount_events IN NUMBER,
                              p_amount_performances IN NUMBER)
        IS
    BEGIN
        generateRandomSongs(p_amount_songs);
        generateRandomArtists(p_amount_artists);
        generateRandomEvents(p_amount_events);
        generateRandomPerformances(p_amount_performances);
    END;
END "PKG_SAMEN_MUZIEK";