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
select 'S1-A : Songs' as table_name,(select count(*) from SONGS )  as amount_rows from dual union
select 'S1-B : Artists' ,(select count(*) from  ARTISTs) from dual union
select 'S1-C : Events' ,(select count(*) from events  ) from dual union
select 'S1-D : Performances' ,(select count(*) from PERFORMANCEs ) from dual union
select 'S2-W : Genre' ,(select count(*) from GENREs ) from dual union
select 'S2-X : Song' ,(select count(*) from  SONGs) from dual union
select 'S2-Y : Review' ,(select count(*) from REVIEWs ) from dual union
select 'S2-Z : Person' ,(select count(*) from PERSONs ) from dual union
select 'S2_  : Country' ,(select count(*) from COUNTRIES ) from dual;
```

![table_overview.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Ftable_overview.png)

## Queries

### S1 @query 1: ARTIST (B) - PERFORMANCE (D) - SONG (A/X)

```oraclesqlplus
SELECT STAGE_NAME as Artist, TITLE as Sang, TO_CHAR(EXTRACT(MINUTE FROM PERFORMANCE_DURATION)) || ':' || TO_CHAR(EXTRACT(SECOND FROM PERFORMANCE_DURATION)) as "For How long"
FROM ARTISTs  a
       JOIN PERFORMANCEs p ON a.ARTIST_ID = p.ARTIST_ID
       JOIN SONGS S on p.SONG_ID = S.SONG_ID;
```

![s1_q1.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Fs1_q1.png)

### S1 @query 2: SONG (A/X) - GENRE (W) - PERFORMANCE (D) - ARTIST (B)

```oraclesqlplus
SELECT TITLE as Song, G.NAME as Genre,A.STAGE_NAME
FROM SONGS S
       JOIN GENREs G on G.GENRE_ID = S.GENRE_ID
       join PERFORMANCEs P on S.SONG_ID = P.SONG_ID
       join ARTISTs  A on P.ARTIST_ID = A.ARTIST_ID;
```

![s1_q2.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Fs1_q2.png)

### S2 @query 1: GENRE (W) - SONG (A/X) - REVIEW (Y) - PERSON (Z) - COUNTRY

```oraclesqlplus
select G.NAME, S.TITLE, S.RELEASEDATE,S.LENGTH,S.BPM,P.NAME || ' (' ||p.EMAIL || ')' as id,P.BIRTHDAY,CU.COUNTRY_NAME,R.SCORE,R.BODy
from GENREs G
       join SONGS S on G.GENRE_ID = S.GENRE_ID
       join REVIEWs R on S.SONG_ID = R.SONG_ID
       join PERSONs P on R.PERSON_ID = P.PERSON_ID
       join COUNTRIES CU on P.COUNTRY_ID = CU.COUNTRY_ID;
```

![s2_q1.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Fs2_q1.png)

### S2 @query 2: REVIEW (Y) - PERSON (Z) - COUNTRY

```oraclesqlplus
select P.NAME || ' (' ||p.EMAIL || ')' as id,P.BIRTHDAY,CU.LETTER_CODE,avg(SCORE)
from REVIEWs R
       join PERSONs P on R.PERSON_ID = P.PERSON_ID
       join COUNTRIES CU on CU.COUNTRY_ID = P.COUNTRY_ID
group by P.NAME || ' (' ||p.EMAIL || ')', P.BIRTHDAY, CU.LETTER_CODE;
```

![s2_q2.png](..%2F..%2FD5_QUERY%2FSAMEN%2Fscreenshots%2Fs2_q2.png)

## Bewijs Domeinen - constraints M2

### S1

- Song: bpm - moet onder 1000

![song_bpm_constraint.png](../S1/constraints/song_bpm_constraint.png)

- Event: end_date > start_date

![event_endDate_startDate_constraint.png](../S1/constraints/event_endDate_startDate_constraint.png)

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
CREATE OR REPLACE VIEW top_3_highest_bpm AS (
                                            SELECT s.SONG_ID,
                                                   s.TITLE,
                                                   s.BPM,
                                                   EXTRACT(MINUTE FROM p.PERFORMANCE_DURATION) || ':' ||
                                                   EXTRACT(SECOND FROM p.PERFORMANCE_DURATION) as PERFORMANACE_DURATION,
                                                   a.STAGE_NAME                               as "sang by",
                                                   e.LOCATION
                                            FROM SONGs s
                                                   JOIN PERFORMANCES p on s.SONG_ID = P.SONG_ID
                                                   JOIN ARTISTs a on p.ARTIST_ID = a.ARTIST_ID
                                                   JOIN EVENTs e on p.EVENT_ID = e.EVENT_ID
                                            ORDER BY s.BPM DESC
                                              FETCH FIRST 3 ROWS ONLY);
```

![top_3_high_bpm.png](..%2F..%2FD3_DDL%2FS1%2Fimg%2Ftop_3_high_bpm.png)

### S2:

- view

```oraclesqlplus
create or replace view S2_view as
(
select song_id, title, releasedate, length, S.genre_id, bpm, name
from SONGs S
       join GENRES G on S.GENRE_ID = G.GENRE_ID
  );
```

![view_S2.png](..%2F..%2FD3_DDL%2FS2%2Fimg%2Fview_S2.png)

## overzicht system privileges

````oraclesqlplus
SELECT USER
FROM DUAL;
SELECT *
FROM USER_TAB_PRIVS;
SELECT *
FROM USER_COL_PRIVS;
````

### S1

![user.png](../../D3_DDL/S1/img/user.png)
![tab_privs.png](../../D3_DDL/S1/img/tab_privs.png)
![col_privs.png](../../D3_DDL/S1/img/col_privs.png)

### S2

![user.png](..%2F..%2FD3_DDL%2FS2%2Fimg%2Fdict_tab_privs%2Fuser.png)
![tab_privs.png](..%2F..%2FD3_DDL%2FS2%2Fimg%2Fdict_tab_privs%2Ftab_privs.png)
![col_privs.png](..%2F..%2FD3_DDL%2FS2%2Fimg%2Fdict_tab_privs%2Fcol_privs.png)

### S1:

```oraclesqlplus
SELECT * FROM TOP_3_HIGHEST_BPM;
SELECT * FROM top_bpm_synonym;
```

![bewijs_public_syn.png](..%2F..%2FD3_DDL%2FS1%2Fimg%2Fbewijs_public_syn.png)

### S2:

````oraclesqlplus
select *
from S2_VIEW;
````

![insert_view_before.png](..%2F..%2FD3_DDL%2FS2%2Fimg%2Finsert_view_before.png)

```oraclesqlplus
insert into S2_VIEW(title, releasedate, length, genre_id, bpm)
values ('InsertFromView',
        TO_DATE('2004-02-16', 'YYYY-MM-DD'),
        INTERVAL '5:16' minute to second,
        (select genre_id from GENRES where name = 'Pop'),
        160)


select *
from S2_VIEW;
````

![bewijs_insert_view.png](..%2F..%2FD3_DDL%2FS2%2Fimg%2Fbewijs_insert_view.png)