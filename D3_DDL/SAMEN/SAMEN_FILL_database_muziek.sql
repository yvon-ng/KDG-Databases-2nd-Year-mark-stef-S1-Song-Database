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
        'mike@mail.com',
        'GR',
        'Berlin');
insert into REVIEWER(names, birthdays, emails, country_code, city)
VALUES ('Emily',
        '2022-03-20',
        'emily@example.com',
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










    Review-tabel
song_id	person_id	Score	Body	review_date
1	1	4.5	Great song!	2022-01-05
1	2	3.0	Not my favorite	2022-01-06
2	3	5.0	Amazing track!	2022-02-20
3	4	4.0	Good beat	2022-03-25
4	5	4.5	Awesome melody	2022-04-15