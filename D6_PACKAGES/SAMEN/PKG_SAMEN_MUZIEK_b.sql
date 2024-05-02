CREATE OR REPLACE PACKAGE BODY "PKG_SAMEN_MUZIEK"
AS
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

    FUNCTION get_random_song
        RETURN VARCHAR2
        IS
        TYPE string_list IS TABLE OF VARCHAR2; -- Definieer een lijsttype van strings
        songs        string_list := string_list('Song A', 'Song B', 'Song C', 'Song D',
                                                'Song E'); -- Lijst
        random_index NUMBER;
    BEGIN
        random_index := TRUNC(generate_random_number(1, songs.COUNT + 1));
        RETURN songs(random_index);
    END;

    FUNCTION get_random_combination(string_list IN VARCHAR2, counter IN NUMBER)
        RETURN VARCHAR2
        IS
        songs         VARCHAR2             := string_list;
        songs_array   SYS.ODCIVARCHAR2LIST := SYS.ODCIVARCHAR2LIST(songs); -- Convert the input string to an array
        random_index  NUMBER;
        random_studio VARCHAR2;
    BEGIN
        -- willekeurig indexnummer binnen de grenzen van de lijst
        random_index := TRUNC(generate_random_number(1, songs_array.COUNT + 1));

        random_studio := random_studio || '_' || TO_CHAR(counter);

        RETURN random_studio;
    END;

    FUNCTION timestamp_diff(a TIMESTAMP, b TIMESTAMP)
        RETURN NUMBER IS
    BEGIN
        RETURN EXTRACT(DAY FROM (a - b)) * 24 * 60 * 60 +
               EXTRACT(HOUR FROM (a - b)) * 60 * 60 +
               EXTRACT(MINUTE FROM (a - b)) * 60 +
               EXTRACT(SECOND FROM (a - b));
    END;

    PROCEDURE generateRandomSongs(s_amount IN NUMBER)
        IS
    BEGIN

    END;

    PROCEDURE generateRandomArtists(a_amount IN NUMBER)
        IS
    BEGIN

    END;

    PROCEDURE generateRandomEvents(e_amount IN NUMBER)
        IS
    BEGIN

    END;

    PROCEDURE generateRandomPerformances(p_amount IN NUMBER)
        IS
    BEGIN

    END;
END "PKG_SAMEN_MUZIEK";