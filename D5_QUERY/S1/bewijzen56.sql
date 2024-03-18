--Laat de usernaam zien
SELECT username
FROM dba_users
WHERE username = 'S1_U1';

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
SELECT * FROM TOP_3_HIGHEST_BPM;
