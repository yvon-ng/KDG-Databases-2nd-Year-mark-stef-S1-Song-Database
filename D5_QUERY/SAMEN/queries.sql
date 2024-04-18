--TABLE overview
select 'S1-A : Songs' as table_name, (select count(*) from SONGS) as amount_rows
from dual
union
select 'S1-B : Artists', (select count(*) from ARTISTs)
from dual
union
select 'S1-C : Events', (select count(*) from events)
from dual
union
select 'S1-D : Performances', (select count(*) from PERFORMANCEs)
from dual
union
select 'S2-W : Genre', (select count(*) from GENREs)
from dual
union
select 'S2-X : Song', (select count(*) from SONGs)
from dual
union
select 'S2-Y : Review', (select count(*) from REVIEWs)
from dual
union
select 'S2-Z : Person', (select count(*) from PERSONs)
from dual
union
select 'S2_  : Country', (select count(*) from COUNTRIES)
from dual;

--S1 query
SELECT STAGE_NAME                                         as Artist,
       TITLE                                              as Sang,
       TO_CHAR(EXTRACT(MINUTE FROM PERFORMANCE_DURATION)) || ':' ||
       TO_CHAR(EXTRACT(SECOND FROM PERFORMANCE_DURATION)) as "For How long"
FROM ARTISTs a
         JOIN PERFORMANCEs p ON a.ARTIST_ID = p.ARTIST_ID
         JOIN SONGS S on p.SONG_ID = S.SONG_ID;

SELECT TITLE as Song, G.NAME as Genre, A.STAGE_NAME
FROM SONGS S
         JOIN GENREs G on G.GENRE_ID = S.GENRE_ID
         join PERFORMANCEs P on S.SONG_ID = P.SONG_ID
         join ARTISTs A on P.ARTIST_ID = A.ARTIST_ID;
--S2 query
select G.NAME,
       S.TITLE,
       S.RELEASEDATE,
       S.LENGTH,
       S.BPM,
       P.NAME || ' (' || p.EMAIL || ')' as id,
       P.BIRTHDAY,
       CU.COUNTRY_NAME,
       R.SCORE,
       R.BODy
from GENREs G
         join SONGS S on G.GENRE_ID = S.GENRE_ID
         join REVIEWs R on S.SONG_ID = R.SONG_ID
         join PERSONs P on R.PERSON_ID = P.PERSON_ID
         join COUNTRIES CU on P.COUNTRY_ID = CU.COUNTRY_ID;

select P.NAME || ' (' || p.EMAIL || ')' as id, P.BIRTHDAY, CU.LETTER_CODE, avg(SCORE)
from REVIEWs R
         join PERSONs P on R.PERSON_ID = P.PERSON_ID
         join COUNTRIES CU on CU.COUNTRY_ID = P.COUNTRY_ID
group by P.NAME || ' (' || p.EMAIL || ')', P.BIRTHDAY, CU.LETTER_CODE;
