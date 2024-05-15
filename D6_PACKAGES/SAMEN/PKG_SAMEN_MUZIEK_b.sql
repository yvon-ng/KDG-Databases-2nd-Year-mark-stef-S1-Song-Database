CREATE OR REPLACE PACKAGE BODY "PKG_SAMEN_MUZIEK"
AS
    -- GLOBAL VARIBALES
    TYPE string_array IS VARRAY(100) OF VARCHAR2(100);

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
    genrses string_array := string_array('Pop', 'Rock', 'Hip Hop', 'Electronic', 'R&B', 'Country', 'Jazz', 'Blues',
                                         'Reggae', 'Classical', 'Folk', 'Metal', 'Punk', 'Funk', 'Soul', 'Indie',
                                         'Alternative', 'EDM', 'Rap', 'Gospel', 'Techno', 'Dubstep', 'Ska', 'Disco',
                                         'House', 'Ambient', 'Trap', 'Grime', 'K-pop', 'Latin', 'Reggaeton', 'Salsa',
                                         'Bollywood', 'J-Pop', 'Fusion', 'Acoustic', 'Chill', 'Instrumental', 'Opera',
                                         'Ragtime', 'Swing', 'Bluegrass', 'Motown', 'Grunge', 'Psychedelic', 'Trip Hop',
                                         'New Wave');

    --GLOBAL HELPER FUNC
    --RANDOM NUMBER
    FUNCTION random_number(p_min IN NUMBER, p_max IN NUMBER)
        RETURN NUMBER AS
    BEGIN
        RETURN TRUNC(dbms_random.value(p_min, p_max));
    END;

    --RANDOM DATE
    FUNCTION random_date(p_start_date IN DATE, p_end_date IN DATE)
        RETURN DATE AS
        v_random_days NUMBER;
    BEGIN
        v_random_days := TRUNC(dbms_random.value(0, p_end_date - p_start_date));
        RETURN p_start_date + v_random_days;
    END;

    --RANDOM TIMESTAMP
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


    --S1
    FUNCTION get_random_song(songs IN string_array) --TODO wordt nergens gebruikt?, vanwege get_random_combinatie. Maar staat in de Milestone beschrijving
        RETURN VARCHAR2
        IS
        random_index NUMBER;
    BEGIN
        random_index := TRUNC(random_number(1, songs.COUNT + 1));
        RETURN songs(random_index);
    END;

    FUNCTION get_random_combination(stringArray IN string_array)
        RETURN VARCHAR2
        IS
        random_index NUMBER;
        random_song  VARCHAR2(255);
    BEGIN
        random_index := TRUNC(random_number(1, stringArray.COUNT + 1));
        random_song := stringArray(random_index) || random_number(0, 10000);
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
        RETURN random_number(v_first_primary_key, v_last_primary_key);
    END;

    FUNCTION get_random_nationality
        RETURN NUMBER
        IS
        v_first_primary_key NUMBER;
        v_last_primary_key  NUMBER;
    BEGIN
        SELECT MIN(COUNTRY_ID), MAX(COUNTRY_ID) INTO v_first_primary_key, v_last_primary_key FROM COUNTRIES;
        RETURN random_number(v_first_primary_key, v_last_primary_key);
    END;


    PROCEDURE generateRandomSongs(p_amount IN NUMBER)
        IS
        v_counter             NUMBER := 0;
        v_random_title        VARCHAR2(255);
        v_random_release_date DATE;
        v_random_length       INTERVAL DAY TO SECOND;
        v_random_genre        NUMBER;
        v_random_bpm          NUMBER;
    BEGIN
        WHILE v_counter < p_amount
            LOOP
                v_random_title := get_random_combination(songs);
                v_random_release_date := random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
                                                     TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_length :=
                        generate_random_interval(random_number(0, 60), random_number(0, 60));
                v_random_genre := get_random_id_from_table('GENRES', 'GENRE_ID');
                v_random_bpm := random_number(0, 999);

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
        v_random_name        VARCHAR2(255);
        v_random_surname     VARCHAR2(255);
        v_random_stage_name  VARCHAR2(255);
        v_random_nationality VARCHAR2(255);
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
        v_random_name       VARCHAR2(255);
        v_random_start_date DATE;
        v_random_end_date   DATE;
        v_random_location   VARCHAR2(255);

    BEGIN
        WHILE v_counter < p_amount
            LOOP
                v_random_name := get_random_combination(event_names); --TODO CHECK NA
                v_random_start_date := random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
                                                   TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
                v_random_end_date := v_random_start_date + random_number(1, 5);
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
                v_isLive := random_number(0, 1);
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
                    v_random_id_part := random_number(1, 3);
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

--     -- S2
--     FUNCTION random_genre_name return VARCHAR2
--         is
--         v_rand_i NUMBER;
--         v_temp   VARCHAR2(255);
--     begin
--         v_rand_i := random_number(1, genrses.COUNT);
--         v_temp := genrses(v_rand_i) || TRUNC(dbms_random.value(100000000, 1000000000));
--
--         return v_temp;
--     end;
--
--
--     PROCEDURE generate_random_Genres(p_amount NUMBER) AS
--         V_genre_name varchar2(255);
--     BEGIN
--         FOR i IN 1 .. p_amount
--             LOOP
--                 V_genre_name := random_genre_name();
--                 Insert Into GENRES (NAME)
--                 values (V_genre_name);
--             END LOOP;
--         COMMIT;
--     END;
--
--
--     FUNCTION generate_random_email(p_first_name VARCHAR2, p_sur_name VARCHAR2)
--         RETURN VARCHAR2 IS
--         v_email_domains string_array;
--         v_email_domain  VARCHAR2(255);
--         v_random_index  NUMBER;
--     BEGIN
--         v_email_domains(1) := 'google.com';
--         v_email_domains(2) := 'outlook.com';
--         v_email_domains(3) := 'telenet.be';
--         v_email_domains(4) := 'yahoo.com';
--         v_email_domains(5) := 'hotmail.com';
--         v_email_domains(6) := 'aol.com';
--         v_email_domains(7) := 'icloud.com';
--         v_random_index := random_number(1, v_email_domains.COUNT);
--         v_email_domain := v_email_domains(TRUNC(v_random_index));
--
--         RETURN p_first_name || '.' || p_sur_name || '@' || v_email_domain;
--     END generate_random_email;
--     --generate reviewer
--     procedure generate_random_reviewer(p_amount number) as
--         V_fname     VARCHAR2(255);
--         v_surname   VARCHAR2(255);
--         v_rand_date date;
--         v_email     varchar2(255);
--         V_nat       number;
--
--     begin
--         FOR i IN 1 .. p_amount
--             LOOP
--                 --name
--                 V_fname := first_names(TRUNC(dbms_random.value(1, first_names.COUNT)));
--                 v_surname := surnames(TRUNC(dbms_random.value(1, surnames.COUNT)));
--                 v_email := generate_random_email(V_fname, v_surname);
--                 v_rand_date := random_date(TO_DATE('2004-02-16', 'YYYY-MM-DD'), SYSDATE);
--                 V_nat := get_random_nationality;
--
--                 Insert Into PERSONS (NAME, BIRTHDAY, EMAIL, COUNTRY_ID)
--                 values (V_fname || ' ' || v_surname, v_rand_date, v_email, V_nat);
--             END LOOP;
--     end;
--     --NATIONALITY
--     PROCEDURE generate_random_countries(p_amount NUMBER) AS
--         v_country_id   NUMBER;
--         v_letter_code  VARCHAR2(2);
--         v_country_name VARCHAR2(100);
--     BEGIN
--         FOR i IN 1 .. p_amount
--             LOOP
--                 -- Generate random values for each field
--                 v_country_id := random_number(1, 1000); -- Assuming country_id is a number between 1 and 1000
--                 v_letter_code := DBMS_RANDOM.string('U', 2); -- Generate a random uppercase string of length 2
--                 v_country_name := DBMS_RANDOM.string('A', 100);
--                 -- Generate a random string of length 100
--
--                 -- Insert the random values into the COUNTRIES table
--                 INSERT INTO COUNTRIES (COUNTRY_ID, LETTER_CODE, COUNTRY_NAME)
--                 VALUES (v_country_id, v_letter_code, v_country_name);
--             END LOOP;
--         COMMIT;
--     END generate_random_countries;
--     -- songs
--     PROCEDURE generate_songs_for_each_genre(p_amount number) AS
--         v_genre_id            GENRES.GENRE_ID%TYPE;
--         CURSOR v_genres IS SELECT GENRE_ID
--                            FROM GENRES;
--         v_random_title        VARCHAR2(255);
--         v_random_release_date DATE;
--         v_random_length       Interval day to second;
--         v_random_bpm          number;
--     BEGIN
--         FOR genre_rec IN v_genres
--             LOOP
--                 v_genre_id := genre_rec.GENRE_ID;
--                 FOR i IN 1..p_amount
--                     LOOP
--                         -- Generate random values for each field
--                         v_random_title := get_random_combination(songs);
--                         v_random_release_date := random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'),
--                                                              TO_DATE(CURRENT_DATE, 'DD-MM-YYYY'));
--                         v_random_length := generate_random_interval(random_number(0, 60), random_number(0, 60));
--                         v_random_bpm := random_number(0, 999);
--
--                         -- Insert the random values into the SONGS table
--                         INSERT INTO SONGS (TITLE, RELEASEDATE, LENGTH, GENRE_ID, BPM)
--                         VALUES (v_random_title, v_random_release_date, v_random_length,
--                                 v_genre_id, v_random_bpm);
--                     END LOOP;
--             END LOOP;
--         COMMIT;
--     END generate_songs_for_each_genre;
--     --generate review
--     PROCEDURE generate_reviews_for_each_song(p_amount number) AS
--         CURSOR v_songs IS SELECT SONG_ID FROM SONGS;
--         v_song_id         SONGS.SONG_ID%TYPE;
--         v_random_reviewer PERSONS.PERSON_ID%TYPE;
--         v_random_rating   NUMBER;
--         v_random_comment  VARCHAR2(255);
--         v_random_date     DATE;
--
--     BEGIN
--         FOR song_rec IN v_songs
--             LOOP
--                 v_song_id := song_rec.SONG_ID;
--                 FOR i IN 1..p_amount
--                     LOOP
--                         -- Generate random values for each field
--                         v_random_reviewer := get_random_id_from_table('PERSONS', 'PERSON_ID');
--                         v_random_rating := random_number(1, 10);
--                         v_random_comment := DBMS_RANDOM.string('A', 255);
--                         v_random_date := random_date(TO_DATE('01-01-1980', 'DD-MM-YYYY'), SYSDATE);
--
--                         -- Insert the random values into the REVIEWS table
--                         INSERT INTO REVIEWS (SONG_ID, PERSON_ID, SCORE, BODY, REVIEW_DATE)
--                         VALUES (v_song_id, v_random_reviewer, v_random_rating, v_random_comment, v_random_date);
--                     END LOOP;
--             END LOOP;
--         COMMIT;
--     END generate_reviews_for_each_song;
--
--
--
--
--
--     procedure bewijs_milestone_5_S2(p_amount_genre number, p_amount_songs number, p_amount_nationalitys number,
--                                     p_amount_persons number, p_amount_reviews number) as
--     begin
--         generate_random_Genres(p_amount_genre);
--         generate_songs_for_each_genre(p_amount_songs);
--         generate_random_countries(p_amount_nationalitys);
--         generate_random_reviewer(p_amount_persons);
--         generate_reviews_for_each_song(p_amount_reviews);
--     end;
END "PKG_SAMEN_MUZIEK";