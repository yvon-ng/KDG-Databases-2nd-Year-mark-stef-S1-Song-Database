-- package specificatie
CREATE OR REPLACE PACKAGE PKG_S2_MUZIEK AS
    FUNCTION LOOKUP_SONG(p_title IN VARCHAR2) RETURN NUMBER;
    FUNCTION LOOKUP_COUNTRY(p_letter_code IN VARCHAR2) RETURN NUMBER;
    FUNCTION LOOKUP_PERSON(p_email IN VARCHAR2) RETURN NUMBER;
    FUNCTION LOOKUP_GENRE(p_genre_name IN VARCHAR2) RETURN NUMBER;

--     PROCEDURE EMPTY_TABLES_S2;
    PROCEDURE BEWIJS_MILESTONE_M4_S1;

    procedure EMPTY_TABLES_S2;
    PROCEDURE ADD_COUNTRY(
        p_countryId IN NUMBER,
        p_abbreviation in varchar2,
        p_name in varchar2
    );
    PROCEDURE ADD_GENRE(
        p_genreName IN varchar
    );
    PROCEDURE ADD_SONG(
        p_title in varchar2,
        p_releasedate in date,
        p_length in interval day to second,
        p_genreName in varchar2,
        p_bpm in number
    );
    PROCEDURE ADD_PERSON(
        p_name in varchar,
        p_birthday in date,
        p_email in varchar,
        p_countryAbv in varchar
    );
    PROCEDURE ADD_REVIEW(
        p_songTitle in VARCHAR,
        p_personEmail in VARCHAR,
        p_score in number,
        p_body in clob,
        p_review_date in date
    );
END PKG_S2_MUZIEK;