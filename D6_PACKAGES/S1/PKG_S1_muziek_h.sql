-- package specificatie
CREATE OR REPLACE PACKAGE "PKG_S1_MUZIEK" AS
    FUNCTION LOOKUP_SONG(p_title IN VARCHAR2) RETURN NUMBER;
    FUNCTION LOOKUP_ARTIST(p_name IN VARCHAR2, p_surname IN VARCHAR2) RETURN NUMBER;
    FUNCTION LOOKUP_EVENT(p_event_name IN VARCHAR,
                          p_event_location IN VARCHAR2) RETURN NUMBER;

    PROCEDURE EMPTY_TABLES_S1;
    PROCEDURE BEWIJS_MILESTONE_M4_S1;

    PROCEDURE ADD_SONG(p_title in varchar2,
                       p_releaseDate in date,
                       p_length in interval day to second,
                       p_genreName in varchar2,
                       p_bpm in number);
    PROCEDURE ADD_ARTIST(p_name in varchar,
                         p_surname in varchar,
                         p_stage_name in varchar,
                         p_countryAbv in CHAR);
    PROCEDURE ADD_EVENT(p_name IN VARCHAR2, p_start_date IN DATE, p_end_date IN DATE, p_location IN VARCHAR2);
    PROCEDURE ADD_PERFORMANCE(p_artist_id IN NUMBER, p_song_id IN NUMBER, p_event_id IN NUMBER, p_is_ive IN NUMBER,
                              p_performance_duration IN INTERVAL DAY TO SECOND);
END PKG_S1_MUZIEK;
-- end



