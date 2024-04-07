CREATE TABLE Genres
(
    genre_id NUMBER generated always as identity,
    name     VARCHAR2(150) unique NOT NULL,
    CONSTRAINT GENRE_ID PRIMARY KEY (genre_id)
);



CREATE TABLE Persons
(
    person_id  NUMBER generated always as identity,
    name       VARCHAR2(150)        NOT NULL,
    Birthday   DATE                 NOT NULL,
    email      VARCHAR2(150) unique NOT NULL,
    country_id number               not null,
    CONSTRAINT person_ID PRIMARY KEY (person_id),
    CONSTRAINT email_format_check CHECK (REGEXP_LIKE(email, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'))
);

CREATE TABLE reviews
(
    song_id     NUMBER NOT NULL,
    person_id   NUMBER NOT NULL,
    score       NUMBER NOT NULL,
    Body        CLOB,
    review_date DATE   NOT NULL,
    CONSTRAINT REVIEW_PK PRIMARY KEY (song_id, person_id),
    CONSTRAINT score_in_range check (score >= 0 AND score <= 10)
);
create table Countries
(
    country_id   number primary key,
    letter_code  char(2) unique not null,
    country_name varchar(70)    not null,
    constraint letter_code_capital check ( letter_code = upper(letter_code) )
);

alter table Persons
    add constraint PERSON_COUNTRY_FK
        foreign key (country_id)
            references Countries (country_id)
                not deferrable;

ALTER TABLE reviews
    ADD CONSTRAINT PERSON_REVIEW_FK
        FOREIGN KEY (person_id)
            REFERENCES Persons (person_id)
                NOT DEFERRABLE;

--TODO check vorige commit