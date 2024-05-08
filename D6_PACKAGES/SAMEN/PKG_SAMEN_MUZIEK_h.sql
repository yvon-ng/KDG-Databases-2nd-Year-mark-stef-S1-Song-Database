CREATE OR REPLACE PACKAGE PKG_SAMEN_MUZIEK AS
    FUNCTION timestamp_diff(a TIMESTAMP, b TIMESTAMP) RETURN NUMBER;
    FUNCTION generate_from_list(p_list SYS.ODCIVARCHAR2LIST) RETURN VARCHAR2;
    FUNCTION generate_random_genre RETURN VARCHAR2;
    FUNCTION generate_random_number(p_min IN NUMBER, p_max IN NUMBER) RETURN NUMBER;
    FUNCTION generate_random_date(p_start_date IN DATE, p_end_date IN DATE) RETURN DATE;
    FUNCTION generate_combination(p_list SYS.ODCIVARCHAR2LIST, p_counter IN NUMBER) RETURN VARCHAR2;
    FUNCTION generate_random_number(min_value IN NUMBER, max_value IN NUMBER)
        RETURN NUMBER;

    FUNCTION generate_random_date(start_date IN DATE, end_date IN DATE)
        RETURN DATE;

    FUNCTION get_random_song
        RETURN VARCHAR2;

    FUNCTION get_random_combination(string_list IN VARCHAR2, counter IN NUMBER)
        RETURN VARCHAR2;

    PROCEDURE generateRandomSongs(s_amount IN NUMBER);

    PROCEDURE generateRandomArtists(a_amount IN NUMBER);

    PROCEDURE generateRandomEvents(e_amount IN NUMBER);

    PROCEDURE generateRandomPerformances(p_amount IN NUMBER);

END PKG_SAMEN_MUZIEK;