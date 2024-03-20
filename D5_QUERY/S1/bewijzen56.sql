--Laat de usernaam zien
SELECT username
FROM dba_users
WHERE username = 'S1_U1';

select user
from dual;

--Geef de output van de correcte dictionary tables voor objecten en system privileges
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

--laat resultaat van synoniem zien
SELECT *
FROM TOP_3_HIGHEST_BPM;

--laat mogelijkheid tot aanpassingen aan tabel A of B zien
--Geef een DML voorbeeld voor 1 van deze mogelijkheden
UPDATE SONG
SET TITLES = 'What is love',
    BPMS   = 456
WHERE SONG_ID = 9;

--voeg een attribuut toe aan de tabel
--Laat zien dat je DDL kan uitvoeren.
ALTER TABLE SONG
    ADD composer_name VARCHAR2(150);
