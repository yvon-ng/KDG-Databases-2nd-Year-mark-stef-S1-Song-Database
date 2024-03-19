# Milestone 3: Creatie Databank en Security
## Identity columns
- Mandatory
    - A: songs: song_id
    - B/X: artists: artist_id
    - Z: Person: person_id
- other:
    - C: events: event_id
    - V: Country: country_id

## Table Counts
```oraclesqlplus
select 'S1-A : Songs' as table_name,(select count(*) from SONG )  as amount_rows from dual union
select 'S1-B : Artists' ,(select count(*) from  ARTIST) from dual union
select 'S1-C : Events' ,(select count(*) from EVENT) from dual union
select 'S1-D : Performances' ,(select count(*) from PERFORMANCE) from dual union
select 'S2-W : Genre' ,(select count(*) from GENRE ) from dual union
select 'S2-X : Song' ,(select count(*) from  SONG) from dual union
select 'S2-Y : Review' ,(select count(*) from REVIEW ) from dual union
select 'S2-Z : Person' ,(select count(*) from PERSON ) from dual union
select 'S2_  : Country' ,(select count(*) from COUNTRY ) from dual;
```
![table_overview.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Ftable_overview.png)

## Queries 
### S1 @query 1: ARTIST (B) -  PERFORMANCE (D) - SONG (A/X)
```oraclesqlplus
SELECT STAGE_NAMES as Artist, TITLES as Sang, TO_CHAR(EXTRACT(MINUTE FROM PERFORMANCE_DURATION)) || ':' || TO_CHAR(EXTRACT(SECOND FROM PERFORMANCE_DURATION)) as "For How long"
FROM ARTIST a
JOIN PERFORMANCE p ON a.ARTIST_ID = p.ARTIST_ID
JOIN SONG S on p.SONG_ID = S.SONG_ID;
```
![s1_q1.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Fs1_q1.png)
### S1 @query 2: SONG (A/X) - GENRE (W) - PERFORMANCE (D) - ARTIST (B)
```oraclesqlplus
SELECT TITLES as Song, G.NAMES as Genre,A.STAGE_NAMES
FROM SONG S
JOIN GENRE G on G.GENRE_ID = S.GENRE_ID
join PERFORMANCE P on S.SONG_ID = P.SONG_ID
join ARTIST A on P.ARTIST_ID = A.ARTIST_ID;
```
![s1_q2.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Fs1_q2.png)
### S2 @query 1: GENRE (W) - SONG (A/X) - REVIEW (Y) - PERSON (Z) - COUNTRY
```oraclesqlplus
select G.NAMES, S.TITLES, S.RELEASEDATES,S.LENGTHS,S.BPMS,P.NAMES || ' (' ||p.EMAILS || ')' as id,P.BIRTHDAYS,CU.COUNTRY_NAME,R.SCORES,R.BODIES
from GENRE G
join SONG S on G.GENRE_ID = S.GENRE_ID
join REVIEW R on S.SONG_ID = R.SONG_ID
join PERSON P on R.PERSON_ID = P.PERSON_ID
join COUNTRY CU on P.COUNTRY_ID = CU.COUNTRY_ID;
```
![s2_q1.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Fs2_q1.png)
### S2 @query 2: REVIEW (Y) - PERSON (Z) - COUNTRY
```oraclesqlplus
select P.NAMES || ' (' ||p.EMAILS || ')' as id,P.BIRTHDAYS,CU.LETTER_CODE,avg(SCORES)
from REVIEW R
join PERSON P on R.PERSON_ID = P.PERSON_ID
join COUNTRY CU on CU.COUNTRY_ID = P.COUNTRY_ID
group by P.NAMES || ' (' ||p.EMAILS || ')', P.BIRTHDAYS, CU.LETTER_CODE;
```
![s2_q2.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Fs2_q2.png)

## Bewijs Domeinen - constraints M2
### S1
- Song: bpm - moet onder 1000

![song_bpm_constraint.png](../../D5_QUERY/S1/constraints/song_bpm_constraint.png)

- Event: end_date > start_date 

![event_endDate_startDate_constraint.png](../../D5_QUERY/S1/constraints/event_endDate_startDate_constraint.png)

### S2
- email van persoon moet een echte email zijn

![email_format_check.png](..%2F..%2FD5_QUERY%2FS2%2Fconstraints%2Femail_format_check.png)

- score van een review moet tussen 0 en 10 zijn

![score_in_range.png](..%2F..%2FD5_QUERY%2FS2%2Fconstraints%2Fscore_in_range.png)

- 2 lettercode voor een land moet in hoofdletters zijn

![letter_code_capital.png](..%2F..%2FD5_QUERY%2FS2%2Fconstraints%2Fletter_code_capital.png)
## Security
### S1: 
- view 
```oraclesqlplus
CREATE OR REPLACE VIEW top_3_highest_bpm AS
SELECT s.SONG_ID,
       s.TITLES,
       s.BPMS,
       EXTRACT(MINUTE FROM p.PERFORMANCE_DURATION) || ':' ||
       EXTRACT(SECOND FROM p.PERFORMANCE_DURATION) as PERFORMANACE_DURATION,
       a.STAGE_NAMES                               as "sang by",
       e.LOCATIONS
FROM SONG s
         JOIN PERFORMANCE p on s.SONG_ID = P.SONG_ID
         JOIN ARTIST a on p.ARTIST_ID = a.ARTIST_ID
         JOIN EVENT e on p.EVENT_ID = e.EVENT_ID
ORDER BY s.BPMS DESC
    FETCH FIRST 3 ROWS ONLY
```
![top_3_high_bpm.png](..%2FS1%2Fimg%2Ftop_3_high_bpm.png)
### S2:
- view
```oraclesqlplus
create or replace view S2_view as
(
select song_id, titles, releasedates, lengths, S.genre_id, bpms, names
from SONG S
         join PROJECT.GENRE G on S.GENRE_ID = G.GENRE_ID
    );
```
![view_S2.png](..%2FS2%2Fimg%2Fview_S2.png)
## overzicht system privileges
![dict_tab_privs.png](screenshots/dict_tab_privs.png)

### S1: 
```oraclesqlplus
SELECT * FROM TOP_3_HIGHEST_BPM;
SELECT * FROM top_bpm_synonym;
```
![bewijs_public_syn.png](..%2FS1%2Fimg%2Fbewijs_public_syn.png)
### S2:
```oraclesqlplus
insert into S2_VIEW(titles, releasedates, lengths, genre_id, bpms)
values ('InsertFromView',
        TO_DATE('2004-02-16', 'YYYY-MM-DD'),
        INTERVAL '5:16' minute to second,
        (select genre_id from GENRE where names = 'Pop'),
        160)
````
![bewijs_insert_view.png](..%2FS2%2Fimg%2Fbewijs_insert_view.png)