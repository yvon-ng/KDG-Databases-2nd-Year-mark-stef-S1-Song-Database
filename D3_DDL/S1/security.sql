--drop statements
DROP USER S1_U1;

--create statements
CREATE USER S1_U1 IDENTIFIED BY StrongPassword1;
GRANT SELECT, INSERT, DELETE, UPDATE, ALTER ON SONG TO S1_U1;

GRANT UPDATE (isLive, performance_duration) ON PERFORMANCE TO S1_U1;