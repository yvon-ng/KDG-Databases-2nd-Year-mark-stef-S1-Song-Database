CREATE OR REPLACE PACKAGE "PKG_SAMEN_MUZIEK"
AS
    TYPE string_array IS TABLE OF VARCHAR2(200) INDEX BY PLS_INTEGER;

    FUNCTION generate_random_number(min_value IN NUMBER, max_value IN NUMBER)
        RETURN NUMBER;

    FUNCTION generate_random_date(start_date IN DATE, end_date IN DATE)
        RETURN DATE;

    FUNCTION get_random_combination(string_list IN VARCHAR2)
        RETURN VARCHAR2;

    PROCEDURE generateRandomSongs(p_amount IN NUMBER);

    PROCEDURE generateRandomArtists(p_amount IN NUMBER);

    PROCEDURE generateRandomEvents(p_amount IN NUMBER);

    PROCEDURE generateRandomPerformances(p_amount IN NUMBER);

    PROCEDURE bewijs_milestone_5_S1(p_amount_songs IN NUMBER, p_amount_artists IN NUMBER, p_amount_events IN NUMBER,
                                    p_amount_performances IN NUMBER);
END "PKG_SAMEN_MUZIEK";