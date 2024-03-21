create or replace view S2_view as
(
select song_id, title, releasedate, length, S.genre_id, bpm, name
from SONGs S
         join GENRES G on S.GENRE_ID = G.GENRE_ID
    );
select *
from S2_VIEW