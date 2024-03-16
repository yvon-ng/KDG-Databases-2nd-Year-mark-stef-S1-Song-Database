SELECT USER
FROM DUAL;
SELECT *
FROM USER_SYS_PRIVS;
select *
from SESSION_PRIVS;
select *
from SYSTEM_PRIVILEGE_MAP;

SELECT *
FROM USER_TAB_PRIVS;
SELECT *
FROM USER_COL_PRIVS;



select *
from S2_VIEW;
insert into S2_VIEW(titles, releasedates, lengths, genre_id, bpms)
values ('InsertFromView',
        TO_DATE('2004-02-16', 'YYYY-MM-DD'),
        INTERVAL '5:16' minute to second,
        (select genre_id from GENRE where names = 'Pop'),
        160)