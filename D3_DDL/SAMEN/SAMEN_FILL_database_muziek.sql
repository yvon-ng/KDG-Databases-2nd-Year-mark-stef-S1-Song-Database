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

--songs


insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Dance with me',
        '1/01/2022',
        '0 00:03:15',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Pop'),
        150);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Blackout',
        '15/02/2020',
        '0 00:04:15',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        200);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Cherry blossoms',
        '20/03/2000',
        '0 00:05:30',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        300);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('as it was',
        '15/09/2023',
        '0 00:02:55',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        20);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Babydoll',
        '05/04/2015',
        '0 00:01:50',
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        600);
--Reviewer / Person
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('jhon',
        '1985-08-10',
        'john@example.com',
        'BE',
        'Antwerpen');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('Mike',
        '1980-04-10',
        'mike@example.com',
        'GR',
        'Berlin');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('Amelie',
        '2022-03-20',
        'amelie@example.com',
        'FR',
        'Paris');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('bilal',
        '2001-08-10',
        'bilal@example.com',
        'BE',
        'Hasselt');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('Domenique',
        '1985-08-10',
        'Domenique@example.com',
        'NL',
        'Amsterdam');
--Reviews
insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'Dance with me'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'jhon@mail.com'),
        5.6,
        'pretty meh',
        '2023-02-02');
insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'Dance with me'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'mike@mail.com'),
        9.8,
        'very good song',
        '2023-04-02');
insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'Blackout'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'jhon@mail.com'),
        9,
        'pretty gud',
        '2022-04-02');
insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'as it was'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'amelie@mail.com'),
        10,
        'omg my fav',
        '2022-04-02');
insert into REVIEW(song_id, reviewer_id, scores, bodys, reviewdates)
VALUES ((select SONG_ID from SONG where TITLES = 'Babydoll'),
        (select REVIEWER_ID from REVIEWER where EMAILS = 'jhon@mail.com'),
        8.9,
        'its pretty fire but can be more catchty',
        '2022-09-02');