CREATE OR REPLACE PACKAGE PKG_SAMEN_MUZIEK AS
    PROCEDURE generate_random_Genres(p_amount_genre number);
    PROCEDURE generate_songs_for_each_genre(p_amount_songs number);
    PROCEDURE generate_random_countries(p_amount_nationalitys number);
    PROCEDURE generate_random_reviewer(p_amount_persons number);
    PROCEDURE generate_reviews_for_each_song(p_amount_reviews number);
    PROCEDURE bewijs_milestone_5_S2(p_amount_genre number, p_amount_songs number, p_amount_nationalitys number, p_amount_persons number, p_amount_reviews number);
END PKG_SAMEN_MUZIEK;