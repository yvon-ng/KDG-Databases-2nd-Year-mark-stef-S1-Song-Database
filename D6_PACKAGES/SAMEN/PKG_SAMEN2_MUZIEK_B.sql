CREATE OR REPLACE PACKAGE BODY "PKG_SAMEN2_MUZIEK"
AS
    TYPE string_array IS VARRAY(100) OF VARCHAR2(100);

    genres_strings string_array := string_array('Pop', 'Rock', 'Hip Hop', 'Electronic', 'R&B', 'Country', 'Jazz',
                                                'Blues',
                                                'Reggae', 'Classical', 'Folk', 'Metal', 'Punk', 'Funk', 'Soul', 'Indie',
                                                'Alternative', 'EDM', 'Rap', 'Gospel', 'Techno', 'Dubstep', 'Ska',
                                                'Disco',
                                                'House', 'Ambient', 'Trap', 'Grime', 'K-pop', 'Latin', 'Reggaeton',
                                                'Salsa',
                                                'Bollywood', 'J-Pop', 'Fusion', 'Acoustic', 'Chill', 'Instrumental',
                                                'Opera',
                                                'Ragtime', 'Swing', 'Bluegrass', 'Motown', 'Grunge', 'Psychedelic',
                                                'Trip Hop',
                                                'New Wave');
    songs_strings string_array := string_array('Shape of You', 'Umbrella', 'Hotline Bling', 'Shake It Off',
                                               'Sicko Mode', 'Dance with me', 'Blackout', 'Cherry blossoms',
                                               'as it was', 'Babydoll');
    first_names string_array := string_array('Ed', 'Robyn', 'Aubrey', 'Taylor',
                                             'Jacques', 'Will', 'Bruno', 'Mac',
                                             'Katheryn', 'Amethyst');
    surnames string_array := string_array('Sheeran', 'Fenty', 'Graham', 'Swift',
                                          'Webster', 'Smith', 'Mars', 'Miller',
                                          'Hudson', 'Kelly');
    emailDomains string_array := string_array('google.com', 'outlook.com', 'telenet.be', 'yahoo.com', 'hotmail.com',
                                              'aol.com', 'icloud.com');
    reviewBodyInhoud string_array := string_array('apple', 'bicycle', 'computer', 'dragon', 'elephant',
                                                  'forest', 'giraffe', 'harmony', 'island', 'jungle',
                                                  'kite', 'lemon', 'mountain', 'notebook', 'ocean',
                                                  'piano', 'quilt', 'rainbow', 'sunflower', 'tiger',
                                                  'umbrella', 'violin', 'whale', 'xylophone', 'yacht',
                                                  'zebra', 'accordion', 'balloon', 'candle', 'dolphin',
                                                  'eagle', 'fountain', 'garden', 'honey', 'igloo',
                                                  'jellyfish', 'kettle', 'lighthouse', 'moon', 'nest',
                                                  'owl', 'penguin', 'queen', 'rocket', 'star',
                                                  'turtle', 'unicorn', 'vase', 'windmill', 'x-ray',
                                                  'yogurt', 'zeppelin', 'avocado', 'backpack', 'camera',
                                                  'daisy', 'eclipse', 'firefly', 'galaxy', 'horizon',
                                                  'iceberg', 'jigsaw', 'kangaroo', 'library', 'mirror',
                                                  'nebula', 'octopus', 'parachute', 'quicksand', 'river',
                                                  'sandcastle', 'treasure', 'utensil', 'volcano', 'waterfall',
                                                  'xenon', 'yawn', 'zeppelin', 'alchemy', 'beach',
                                                  'cactus', 'desert', 'echo', 'feather', 'glacier',
                                                  'helicopter', 'internet', 'jungle', 'key', 'lantern',
                                                  'mountaineer', 'night', 'orchestra', 'pyramid', 'quasar');

    countryNames string_array := string_array('Canada', 'Brazil', 'Australia', 'Japan', 'Germany', 'France', 'Italy',
                                              'Mexico', 'Russia', 'India', 'China', 'South Africa', 'Egypt',
                                              'Argentina', 'Chile', 'Nigeria', 'Kenya', 'Spain', 'Portugal', 'Greece',
                                              'Turkey', 'South Korea', 'Thailand', 'Vietnam', 'Saudi Arabia', 'Sweden',
                                              'Norway', 'Finland', 'Denmark', 'Netherlands', 'Belgium', 'Switzerland',
                                              'Austria', 'Poland', 'Czech Republic', 'Hungary', 'Romania', 'Bulgaria',
                                              'Croatia', 'Serbia', 'Israel', 'United Arab Emirates', 'Qatar',
                                              'New Zealand', 'Indonesia', 'Malaysia', 'Singapore', 'Philippines',
                                              'Pakistan', 'Bangladesh');
    -- HELPERS
    FUNCTION random_number(p_min IN NUMBER, p_max IN NUMBER)
        RETURN NUMBER AS
    BEGIN
        RETURN TRUNC(dbms_random.value(p_min, p_max));
    END;

    FUNCTION random_date(p_start_date IN DATE, p_end_date IN DATE)
        RETURN DATE AS
        v_random_days NUMBER;
    BEGIN
        v_random_days := TRUNC(dbms_random.value(0, p_end_date - p_start_date));
        RETURN p_start_date + v_random_days;
    END;

    --NO USAGE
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
            v_min_seconds := 0; -- Default to 0 if no min timestamp specified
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

    FUNCTION random_song_name return VARCHAR2
        is
        v_rand_i NUMBER;
        v_temp   VARCHAR2(255);
    begin
        v_rand_i := random_number(1, songs_strings.COUNT);
        v_temp := songs_strings(v_rand_i) || TRUNC(dbms_random.value(1, 1000));

        return v_temp;
    end;

    FUNCTION random_genre_name return VARCHAR2
        is
        v_rand_i NUMBER;
        v_temp   VARCHAR2(255);
    begin
        v_rand_i := random_number(1, genres_strings.COUNT);
        v_temp := genres_strings(v_rand_i) || TRUNC(dbms_random.value(1, 1000));

        return v_temp;
    end;

    FUNCTION generate_random_email(p_first_name VARCHAR2, p_sur_name VARCHAR2)
        RETURN VARCHAR2 IS
        v_email_domain VARCHAR2(255);
        v_random_index NUMBER;
    BEGIN
        v_random_index := random_number(1, emailDomains.COUNT);
        v_email_domain := emailDomains(TRUNC(v_random_index));

        RETURN p_first_name || '.' || p_sur_name || random_number(0, 900) || '@' || v_email_domain;
    END generate_random_email;

    FUNCTION get_random_country_id RETURN NUMBER IS
        v_random_country_id NUMBER;
    BEGIN
        SELECT country_id
        INTO v_random_country_id
        FROM (SELECT country_id
              FROM countries
              ORDER BY DBMS_RANDOM.VALUE)
        WHERE ROWNUM = 1;

        RETURN v_random_country_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END get_random_country_id;

    FUNCTION randBody(p_amount_words NUMBER) RETURN VARCHAR2 IS
        v_random_word  VARCHAR2(255);
        v_random_index NUMBER;
        v_result       clob := '';
    BEGIN
        FOR i IN 1..p_amount_words
            LOOP
                v_random_index := TRUNC(DBMS_RANDOM.VALUE(1, reviewBodyInhoud.COUNT));
                v_random_word := reviewBodyInhoud(v_random_index);
                v_result := v_result || ' ' || v_random_word;
            END LOOP;

        RETURN LTRIM(v_result);
    END randBody;

    FUNCTION randCountry RETURN VARCHAR2 IS
        v_random_word  VARCHAR2(70);
        v_random_index NUMBER;
        v_result       VARCHAR2(70) := '';
    BEGIN
        FOR i IN 1..2
            LOOP
                v_random_index := TRUNC(DBMS_RANDOM.VALUE(1, countryNames.COUNT));
                v_random_word := countryNames(v_random_index);
                v_result := v_result || ' ' || v_random_word;
            END LOOP;

        RETURN LTRIM(v_result || ' ' || random_number(0, 99));
    END randCountry;

    --S2_ nat
    PROCEDURE generate_random_countries(p_amount NUMBER) AS
        v_country_id   NUMBER;
        v_letter_code  VARCHAR2(2);
        v_country_name VARCHAR2(100);
        v_1            number := 0;
        v_2            number := 0;
        B_startDate    timestamp;
        B_endDate      timestamp;
    begin
        B_startDate := CURRENT_TIMESTAMP;

        FOR i IN 1 .. p_amount
            LOOP
            -- Generate random values for each field
            --v_country_id := random_number(1, 1000); -- Assuming country_id is a number between 1 and 1000
                v_1 := (TRUNC(MOD(i, 26)));
                IF v_1 = 0 then
                    v_2 := v_2 + 1;
                end if;
                v_letter_code := chr(65 + v_2) || chr(65 + v_1);
                v_country_name := randCountry;
                -- Generate a random string of length 100

                -- Insert the random values into the COUNTRIES table
                INSERT INTO COUNTRIES (COUNTRY_ID, LETTER_CODE, COUNTRY_NAME)
                VALUES (i, v_letter_code, v_country_name);
            END LOOP;
        COMMIT;
        B_endDate := CURRENT_TIMESTAMP;
        dbms_output.put_line('generated ' || p_amount || ' of countries in ' || timestamp_diff(B_endDate, B_startDate));
    END generate_random_countries;

    --S2_W genre


    PROCEDURE generate_random_Genres(p_amount NUMBER) AS
        V_genre_name varchar2(255);
        B_startDate  timestamp;
        B_endDate    timestamp;
    begin
        B_startDate := CURRENT_TIMESTAMP;

        FOR i IN 1 .. p_amount
            LOOP
                V_genre_name := random_genre_name();
                Insert Into GENRES (NAME)
                values (V_genre_name);
            END LOOP;
        COMMIT;
        B_endDate := CURRENT_TIMESTAMP;
        dbms_output.put_line('generated ' || p_amount || ' of genres in ' || timestamp_diff(B_endDate, B_startDate));
    END;

    --S2_X song
    procedure generate_random_songs(p_amount number) as
        TYPE genre_id_array IS TABLE OF GENRES.GENRE_ID%TYPE;
        v_genre_ids genre_id_array;
        V_song_name varchar2(255);
        V_song_date date;
        V_song_len  INTERVAL DAY to second;
        V_genre_id  number;
        V_song_bpm  number;
        B_startDate timestamp;
        B_endDate   timestamp;
    begin
        B_startDate := CURRENT_TIMESTAMP;

        SELECT GENRE_ID BULK COLLECT INTO v_genre_ids FROM GENRES;

        FOR i IN 1..v_genre_ids.COUNT
            LOOP
                for j in 1..p_amount
                    loop
                        V_song_name := random_song_name;
                        V_song_date := random_date(TO_DATE('2004-02-16', 'YYYY-MM-DD'), CURRENT_DATE);
                        V_song_len := generate_random_interval(20, 10);
                        V_genre_id := v_genre_ids(i);
                        V_song_bpm := random_number(1, 900);


                        insert into SONGS (TITLE, RELEASEDATE, LENGTH, GENRE_ID, BPM)
                        values (V_song_name, V_song_date, V_song_len, V_genre_id, V_song_bpm);

                    END LOOP;
            END LOOP;
        commit;
        B_endDate := CURRENT_TIMESTAMP;
        dbms_output.put_line('generated ' || p_amount || ' of songs in ' || timestamp_diff(B_endDate, B_startDate));
    end;
    --S2_W person
    procedure generate_random_persons(p_amount number) as
        V_fname     VARCHAR2(255);
        v_surname   VARCHAR2(255);
        v_rand_date date;
        v_email     varchar2(255);
        V_nat       number;
        B_startDate timestamp;
        B_endDate   timestamp;
    begin
        B_startDate := CURRENT_TIMESTAMP;

        FOR i IN 1 .. p_amount
            LOOP
                --name
                V_fname := first_names(TRUNC(dbms_random.value(1, first_names.COUNT)));
                v_surname := surnames(TRUNC(dbms_random.value(1, surnames.COUNT)));
                v_email := generate_random_email(V_fname, v_surname);
                v_rand_date := random_date(TO_DATE('2004-02-16', 'YYYY-MM-DD'), SYSDATE);
                V_nat := get_random_country_id;

                Insert Into PERSONS (NAME, BIRTHDAY, EMAIL, COUNTRY_ID)
                values (V_fname || ' ' || v_surname, v_rand_date, v_email, V_nat);
            END LOOP;
        commit;
        B_endDate := CURRENT_TIMESTAMP;
        dbms_output.put_line('generated ' || p_amount || ' of persons in ' || timestamp_diff(B_endDate, B_startDate));
    end;

    --S2_Z REVIEWS
    procedure generate_random_reviews(p_amount number) as
        TYPE song_id_array IS TABLE OF SONGS.SONG_ID%TYPE;
        TYPE person_id_array IS TABLE OF PERSONS.PERSON_ID%TYPE;
        v_song_ids   song_id_array;
        v_person_ids person_id_array;
        v_score      number;
        v_body       clob;
        v_rand_date  date;
        B_startDate  timestamp;
        B_endDate    timestamp;
    begin
        B_startDate := CURRENT_TIMESTAMP;

        SELECT SONG_ID BULK COLLECT INTO v_song_ids FROM SONGS;
        SELECT PERSON_ID BULK COLLECT INTO v_person_ids FROM PERSONS;

        --for each song generate a review from everybody
        for s in 1.. v_song_ids.COUNT
            loop
                for p in 1 ..v_person_ids.COUNT --p_amount
                    loop
                        v_score := random_number(1, 10);
                        v_body := randBody(random_number(1, 10));
                        v_rand_date := random_date(TO_DATE('2004-02-16', 'YYYY-MM-DD'), SYSDATE);

                        insert into REVIEWS (SONG_ID, PERSON_ID, SCORE, BODY, REVIEW_DATE)
                        values (s, p, v_score, v_body, v_rand_date);
                        commit;
                    end loop;
            end loop;
        commit;
        B_endDate := CURRENT_TIMESTAMP;
        dbms_output.put_line('generated ' || p_amount || ' of reviews in ' || timestamp_diff(B_endDate, B_startDate));
    end;

    --BEWIJS
    PROCEDURE BEWIJS_M5_S2 as
    begin
        PROJECT.PKG_SAMEN2_MUZIEK.GENERATE_RANDOM_GENRES(30);
        PROJECT.PKG_SAMEN2_MUZIEK.GENERATE_RANDOM_COUNTRIES(30);
        PROJECT.PKG_SAMEN2_MUZIEK.GENERATE_RANDOM_PERSONS(60);
        PROJECT.PKG_SAMEN2_MUZIEK.GENERATE_RANDOM_SONGS(30);
        PROJECT.PKG_SAMEN2_MUZIEK.GENERATE_RANDOM_REVIEWS(-1);
    end;

    PROCEDURE BEWIJS_RANDOM_M5 as
    begin
        --random interval
        dbms_output.put_line('random interval');
        dbms_output.put_line(generate_random_interval(60, 40));
        --random genre_name
        dbms_output.put_line('random genre name');
        dbms_output.put_line(random_genre_name());
        --random random_email
        dbms_output.put_line('random email for "stef" "brouwers"');
        dbms_output.put_line(generate_random_email('stef', 'brouwers'));
        --random randCountry
        dbms_output.put_line('random country name');
        dbms_output.put_line(randCountry());
    end;
END "PKG_SAMEN2_MUZIEK";