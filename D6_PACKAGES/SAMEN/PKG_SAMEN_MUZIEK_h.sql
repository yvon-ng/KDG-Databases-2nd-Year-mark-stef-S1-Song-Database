CREATE OR REPLACE PACKAGE PKG_SAMEN_MUZIEK AS
    FUNCTION get_random_nationality RETURN NUMBER;
    PROCEDURE generateRandomSongs(p_amount IN NUMBER);
    PROCEDURE generateRandomArtists(p_amount IN NUMBER);
    PROCEDURE generateRandomEvents(p_amount IN NUMBER);
    PROCEDURE generateRandomPerformances(p_amount IN NUMBER);
    PROCEDURE bewijs_m5_S1;
    PROCEDURE bewijs_m7_S1(p_is_bulk_inserts NUMBER DEFAULT 1);
END PKG_SAMEN_MUZIEK;