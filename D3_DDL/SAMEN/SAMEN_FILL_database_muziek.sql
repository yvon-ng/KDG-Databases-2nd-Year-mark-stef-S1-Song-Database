--genre
insert into GENRE(NAMES)
values ('Pop');
insert into GENRE(NAMES)
values ('Rock');
insert into GENRE(NAMES)
values ('Hip Hop');
insert into GENRE(NAMES)
values ('Jazz');
insert into GENRE(NAMES)
values ('Electronic');

commit;
--songs
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Dance with me',
        TO_DATE('2022-01-01', 'YYYY-MM-DD'),
        '0 00:03:15',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Pop'),
        150);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Blackout',
        TO_DATE('2020-02-15', 'YYYY-MM-DD'),
        '0 00:04:15',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        200);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Cherry blossoms',
        TO_DATE('2000-03-20', 'YYYY-MM-DD'),
        '0 00:05:30',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        300);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('as it was',
        TO_DATE('2023-09-15', 'YYYY-MM-DD'),
        '0 00:02:55',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        20);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Babydoll',
        TO_DATE('2015-04-05', 'YYYY-MM-DD'),
        '0 00:01:50',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        600);
commit;
--Reviewer / Person
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('jhon',
        TO_DATE('1985-08-10', 'YYYY-MM-DD'),
        'jhon@example.com',
        'BE',
        'Antwerpen');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('Mike',
        TO_DATE('1980-04-10', 'YYYY-MM-DD'),
        'mike@example.com',
        'GR',
        'Berlin');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('Amelie',
        TO_DATE('2022-03-20', 'YYYY-MM-DD'),
        'amelie@example.com',
        'FR',
        'Paris');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('bilal',
        TO_DATE('2001-08-10', 'YYYY-MM-DD'),
        'bilal@example.com',
        'BE',
        'Hasselt');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('Domenique',
        TO_DATE('1985-08-10', 'YYYY-MM-DD'),
        'Domenique@example.com',
        'NL',
        'Amsterdam');
commit;
--Reviews
insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'Dance with me'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'jhon@example.com'),
        5.6,
        'pretty meh',
        TO_DATE('2023-02-02', 'YYYY-MM-DD'));
insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'Dance with me'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'mike@example.com'),
        9,
        'very good song',
        TO_DATE('2023-04-02', 'YYYY-MM-DD'));

insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'Blackout'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'jhon@example.com'),
        9,
        'pretty gud',
        TO_DATE('2022-04-02', 'YYYY-MM-DD'));

insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'as it was'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'amelie@example.com'),
        10,
        'omg my fav',
        TO_DATE('2022-04-02', 'YYYY-MM-DD'));
        insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'Babydoll'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'jhon@example.com'),
        8,
        'its pretty fire but can be more catchty',
        TO_DATE('2022-09-02', 'YYYY-MM-DD'));
commit;