-- package specificatie
CREATE OR REPLACE PACKAGE "PKG_S1_MUZIEK" AS

    PROCEDURE EMPTY_TABLES_S1;
    PROCEDURE BEWIJS_MILESTONE_M4_S1;

    FUNCTION LOOKUP_SONG(p_title IN VARCHAR2) RETURN NUMBER;
    PROCEDURE ADD_SONG(p_title IN VARCHAR2,
                       p_releaseDate IN DATE,
                       p_length IN INTERVAL DAY TO SECOND,
                       p_genreName IN VARCHAR2,
                       p_bpm IN NUMBER);

END PKG_S1_MUZIEK;
-- end



