--constraint bewijs
-- valid email constraint
insert into persons(name, birthday, email, country_id)
VALUES ('EmailTest',
        TO_DATE(' 2024-03-15 ', ' YYYY-MM-DD '),
        'geenemail@mail',
        (select COUNTRY_ID from COUNTRIES where LETTER_CODE = 'FR'));

insert into REVIEWS(song_id, person_id, score, body, review_date)
VALUES ((select SONG_ID from SONGs where TITLE = 'Shape of You'),
        (select person_ID from persons where EMAIL = 'jhon@example.com'),
        56,
        'very good',
        TO_DATE(' 202-03-15 ', ' YYYY-MM-DD '));

insert into COUNTRIES(country_id, letter_code, country_name)
VALUES (6000, 'fk', 'Fake Country')