CREATE OR REPLACE PACKAGE "PKG_SAMEN2_MUZIEK" AS
    FUNCTION generate_random_timestamp(p_min_timestamp TIMESTAMP DEFAULT NULL) RETURN TIMESTAMP;
    FUNCTION generate_random_interval(max_minutes IN NUMBER, max_seconds IN NUMBER) RETURN INTERVAL DAY TO SECOND;
    FUNCTION timestamp_diff(a TIMESTAMP, b TIMESTAMP) RETURN NUMBER;
    FUNCTION random_genre_name RETURN VARCHAR2;
    FUNCTION generate_random_email(p_first_name VARCHAR2, p_sur_name VARCHAR2) RETURN VARCHAR2;
    FUNCTION randCountry RETURN VARCHAR2;
    PROCEDURE generate_random_Genres(p_amount NUMBER);
    PROCEDURE generate_random_songs(p_amount NUMBER);
    PROCEDURE generate_random_countries(p_amount NUMBER);
    procedure generate_random_persons(p_amount number);
    procedure generate_random_reviews(p_amount number);
    PROCEDURE BEWIJS_M5_S2;
    PROCEDURE BEWIJS_RANDOM_M5;

    PROCEDURE generate_random_Genres_bulk(p_amount NUMBER);
    PROCEDURE generate_random_countries_bulk(p_amount NUMBER);
    procedure generate_random_persons_bulk(p_amount number);
    procedure generate_random_songs_bulk(p_amount number);
    procedure generate_random_reviews_bulk(p_amount number);
    PROCEDURE BEWIJS_M5_S2_BULK;
END "PKG_SAMEN2_MUZIEK";