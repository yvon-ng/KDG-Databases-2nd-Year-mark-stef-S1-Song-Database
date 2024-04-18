drop role S2_R1;
drop role S2_R2;
drop user Student2 cascade;

create role S2_R1;
grant All PRIVILEGES on SONGS to S2_R1;
commit;


create role S2_R2;
grant insert, select, delete on REVIEWS to S2_R2;
commit;


create user Student2 identified by Student_1234;
grant connect to Student2;
grant S2_R1 to Student2;
grant S2_R2 to Student2;
commit;

--needed for insert into view
grant select, insert on PROJECT.S2_VIEW to Student2;
grant select on GENRES to Student2;
commit;
