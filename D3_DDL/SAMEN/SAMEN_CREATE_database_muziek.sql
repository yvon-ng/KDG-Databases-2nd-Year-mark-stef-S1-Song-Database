--drop
BEGIN
    execute immediate 'drop table Events cascade constraints purge';
    execute immediate 'drop table Artists cascade constraints purge';
    execute immediate 'drop table Genres cascade constraints purge';
    execute immediate 'drop table Persons cascade constraints purge';
    execute immediate 'drop table Songs cascade constraints purge';
    execute immediate 'drop table Performances cascade constraints purge';
    execute immediate 'drop table reviews cascade constraints purge';
    execute immediate 'drop table Countries cascade constraints purge';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -942 THEN
            NULL; -- Table does not exist
        ELSE
            RAISE; -- Re-raise any exception (other than table not existing)
        END IF;
END;
commit;
--Tables

CREATE TABLE Events
(
    event_id   NUMBER generated always as identity,
    name       VARCHAR2(150) NOT NULL,
    start_date DATE          NOT NULL,
    end_date   DATE          NOT NULL,
    location   VARCHAR2(150) NOT NULL,
    CONSTRAINT EVENT_ID PRIMARY KEY (event_id),
    constraint endDate_after_startDate check ( end_date > start_date )
);


CREATE TABLE Artists
(
    artist_id   NUMBER generated always as identity,
    name        VARCHAR2(150),
    surname     VARCHAR2(150),
    stage_name  VARCHAR2(150) NOT NULL,
    nationality number,
    CONSTRAINT ARTISTS_ID PRIMARY KEY (artist_id)
);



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


CREATE TABLE Songs
(
    song_id     NUMBER generated always as identity,
    title       VARCHAR2(150)          NOT NULL,
    releaseDate DATE                   NOT NULL,
    length      INTERVAL day TO SECOND NOT NULL,
    genre_id    NUMBER                 NOT NULL,
    bpm         NUMBER,
    CONSTRAINT SONG_ID PRIMARY KEY (song_id),
    CONSTRAINT bmp_limit CHECK (bpm <= 1000)
);


CREATE TABLE Performances
(
    artist_id            NUMBER                 NOT NULL,
    song_id              NUMBER                 NOT NULL,
    event_id             NUMBER                 NOT NULL,
    isLive               NUMBER                 NOT NULL,
    performance_duration interval day to second NOT NULL,
    dj                   VARCHAR(255),
    collaborator         VARCHAR2(255),
    CONSTRAINT PERFORMANCE_ID PRIMARY KEY (artist_id, song_id, event_id) not deferrable,
    CONSTRAINT isLive_bool check ((isLive = 0) or (isLive = 1))
) PARTITION BY RANGE (isLive)
(
    PARTITION non_live_performances VALUES LESS THAN (1), -- voor een 0 value
    PARTITION live_performances VALUES LESS THAN (2) -- voor een 1 value
);


CREATE TABLE reviews
(
    song_id     NUMBER NOT NULL,
    person_id   NUMBER NOT NULL,
    score       NUMBER NOT NULL,
    Body        VARCHAR2(255),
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

--FK
alter table Persons
    add constraint PERSON_COUNTRY_FK
        foreign key (country_id)
            references Countries (country_id)
                not deferrable;

ALTER TABLE Performances
    ADD CONSTRAINT EVENT_FK
        FOREIGN KEY (event_id)
            REFERENCES Events (event_id)
                not deferrable;

ALTER TABLE Performances
    ADD CONSTRAINT ARTISTS_ALBUMS_FK
        FOREIGN KEY (artist_id)
            REFERENCES Artists (artist_id)
                not deferrable;

ALTER TABLE Songs
    ADD CONSTRAINT GENRE_SONG_FK
        FOREIGN KEY (genre_id)
            REFERENCES Genres (genre_id)
                not deferrable;

ALTER TABLE reviews
    ADD CONSTRAINT PERSON_REVIEW_FK
        FOREIGN KEY (person_id)
            REFERENCES Persons (person_id)
                not deferrable;

ALTER TABLE reviews
    ADD CONSTRAINT SONG_REVIEW_FK
        FOREIGN KEY (song_id)
            REFERENCES Songs (song_id)
                not deferrable;

ALTER TABLE Performances
    ADD CONSTRAINT SONGS_PERFORMANCE_FK
        FOREIGN KEY (song_id)
            REFERENCES Songs (song_id)
                not deferrable;

ALTER TABLE Artists
    ADD CONSTRAINT ARTIST_NAT_FK
        foreign key (nationality)
            references Countries (country_id)
                not deferrable;