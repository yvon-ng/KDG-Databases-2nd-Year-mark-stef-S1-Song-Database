--constraint bewijs
-- valid email cnonstraint
insert into person(names, birthdays, emails, country_id)
VALUES ('EmailTest',
        TO_DATE(' 2024-03-15 ', ' YYYY-MM-DD '),
        'geenemail@mail',
        (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'FR'));

insert into REVIEW(song_id, person_id, scores, bodies, review_dates)
VALUES ((select SONG_ID from SONG where TITLES = 'Shape of You'),
        (select person_ID from person where EMAILS = 'jhon@example.com'),
        56,
        'very good',
        TO_DATE(' 202-03-15 ', ' YYYY-MM-DD '));

insert into COUNTRY(country_id, letter_code, country_name)
VALUES (6000, 'fk','Fake Country')