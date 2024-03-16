drop role S2_R1;
drop role S2_R2 ;
drop user Student2 cascade ;

create role S2_R1;
grant All PRIVILEGES on SONG to S2_R1;
commit;


create role S2_R2;
grant insert,select,delete on REVIEW to S2_R2;
commit;


create user Student2 identified by Student_1234;
grant connect to Student2;
grant S2_R1 to Student2;
grant S2_R2 to Student2;
commit;

--needed for insert into view
grant select,insert on PROJECT.S2_VIEW to Student2;
grant select on GENRE to Student2;
commit;
