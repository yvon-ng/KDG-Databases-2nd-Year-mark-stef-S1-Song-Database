create or replace view S2_view as
(
select song_id, titles, releasedates, lengths, S.genre_id, bpms, names
from SONG S
         join PROJECT.GENRE G on S.GENRE_ID = G.GENRE_ID
    );
select *
from S2_VIEW
