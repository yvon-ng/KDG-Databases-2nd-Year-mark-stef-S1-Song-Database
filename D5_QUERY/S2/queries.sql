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

--S2 query
