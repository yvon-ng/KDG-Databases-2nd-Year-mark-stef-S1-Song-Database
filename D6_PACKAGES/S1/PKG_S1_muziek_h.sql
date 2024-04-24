-- package specificatie
CREATE OR REPLACE PACKAGE "PKG_S1_MUZIEK" AS

    PROCEDURE EMPTY_TABLES_S1;
    PROCEDURE BEWIJS_MILESTONE_M4_S1;

    FUNCTION LOOKUP_SONG(p_title IN VARCHAR2) RETURN NUMBER;
    PROCEDURE ADD_SONG(p_title in varchar2,
                       p_releaseDate in date,
                       p_length in interval day to second,
                       p_genreName in varchar2,
                       p_bpm in number);

END PKG_S1_MUZIEK;
-- end



