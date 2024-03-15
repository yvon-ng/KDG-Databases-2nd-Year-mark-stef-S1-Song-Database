--TABLE overview
select 'S1-A : Songs' as table_name,(select count(*) from SONG )  as amount_rows from dual union
select 'S1-B : Artists' ,(select count(*) from  ARTIST) from dual union
select 'S1-C : Events' ,(select count(*) from EVENT) from dual union
select 'S1-D : Performances' ,(select count(*) from PERFORMANCE) from dual union
select 'S2-W : Genre' ,(select count(*) from GENRE ) from dual union
select 'S2-X : Song' ,(select count(*) from  SONG) from dual union
select 'S2-Y : Review' ,(select count(*) from REVIEW ) from dual union
select 'S2-Z : Person' ,(select count(*) from PERSON ) from dual union
select 'S2_  : Country' ,(select count(*) from COUNTRY ) from dual;

--S1 query
SELECT STAGE_NAMES as Artist, TITLES as Sang, TO_CHAR(EXTRACT(MINUTE FROM PERFORMANCE_DURATION)) || ':' || TO_CHAR(EXTRACT(SECOND FROM PERFORMANCE_DURATION)) as "For How long"
FROM ARTIST a
JOIN PERFORMANCE p ON a.ARTIST_ID = p.ARTIST_ID
JOIN SONG S on p.SONG_ID = S.SONG_ID;

SELECT TITLES as Song, G.NAMES as Genre,A.STAGE_NAMES
FROM SONG S
JOIN GENRE G on G.GENRE_ID = S.GENRE_ID
join PERFORMANCE P on S.SONG_ID = P.SONG_ID
join ARTIST A on P.ARTIST_ID = A.ARTIST_ID;
--S2 query
select G.NAMES, S.TITLES, S.RELEASEDATES,S.LENGTHS,S.BPMS,P.NAMES || ' (' ||p.EMAILS || ')' as id,P.BIRTHDAYS,CU.COUNTRY_NAME,R.SCORES,R.BODIES
from GENRE G
join SONG S on G.GENRE_ID = S.GENRE_ID
join REVIEW R on S.SONG_ID = R.SONG_ID
join PERSON P on R.PERSON_ID = P.PERSON_ID
join COUNTRY CU on P.COUNTRY_ID = CU.COUNTRY_ID;

select P.NAMES || ' (' ||p.EMAILS || ')' as id,P.BIRTHDAYS,CU.LETTER_CODE,avg(SCORES)
from REVIEW R
join PERSON P on R.PERSON_ID = P.PERSON_ID
join COUNTRY CU on CU.COUNTRY_ID = P.COUNTRY_ID
group by P.NAMES || ' (' ||p.EMAILS || ')', P.BIRTHDAYS, CU.LETTER_CODE;
