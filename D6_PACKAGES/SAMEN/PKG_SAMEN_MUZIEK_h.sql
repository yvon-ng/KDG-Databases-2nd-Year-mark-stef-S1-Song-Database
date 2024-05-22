CREATE OR REPLACE PACKAGE PKG_SAMEN_MUZIEK AS
    FUNCTION get_random_nationality RETURN NUMBER;
    PROCEDURE generateRandomSongs(p_amount IN NUMBER);
    PROCEDURE generateRandomArtists(p_amount IN NUMBER);
    PROCEDURE generateRandomEvents(p_amount IN NUMBER);
    PROCEDURE generateRandomPerformances(p_amount IN NUMBER);
    PROCEDURE bewijs_m5_S1;
END PKG_SAMEN_MUZIEK;