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
select 'S2-Y : Review', (select count(*) from REVIEWs)
from dual
union
select 'S2-Z : Person', (select count(*) from PERSONs)
from dual
union
select 'S2_  : Country', (select count(*) from COUNTRIES)
from dual;


ALTER PACKAGE PROJECT.PKG_S1_MUZIEK COMPILE;
ALTER PACKAGE PROJECT.PKG_S1_MUZIEK COMPILE BODY;
ALTER PACKAGE PROJECT.PKG_S2_MUZIEK COMPILE;
ALTER PACKAGE PROJECT.PKG_S2_MUZIEK COMPILE BODY;

SELECT object_name, object_type
FROM DBA_OBJECTS
WHERE status = 'INVALID';


begin
    PROJECT.PKG_S1_MUZIEK.EMPTY_TABLES_S1();
    PROJECT.PKG_S2_MUZIEK.EMPTY_TABLES_S2();
end;

ALTER PACKAGE PROJECT.PKG_S1_MUZIEK COMPILE BODY;
ALTER PACKAGE PROJECT.PKG_S2_MUZIEK COMPILE BODY;

begin
    PROJECT.PKG_S2_MUZIEK.BEWIJS_MILESTONE_M4_S2();
    PROJECT.PKG_S1_MUZIEK.BEWIJS_MILESTONE_M4_S1();
end;

purge recyclebin