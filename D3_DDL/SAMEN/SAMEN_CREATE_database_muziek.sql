--drop
BEGIN
    execute immediate 'drop table Event cascade constraints purge';
    execute immediate 'drop table Artist cascade constraints purge';
    execute immediate 'drop table Genre cascade constraints purge';
    execute immediate 'drop table person cascade constraints purge';
    execute immediate 'drop table Song cascade constraints purge';
    execute immediate 'drop table Performance cascade constraints purge';
    execute immediate 'drop table review cascade constraints purge';
    execute immediate 'drop table Country cascade constraints purge';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -942 THEN
            NULL; -- Table does not exist
        ELSE
            RAISE; -- Re-raise any exception (other than table not existing)
        END IF;
END;
--Tables

CREATE TABLE Event
(
    event_id    NUMBER generated always as identity,
    names       VARCHAR2(150) NOT NULL,
    start_dates DATE          NOT NULL,
    end_dates   DATE          NOT NULL,
    locations   VARCHAR2(150) NOT NULL,
    CONSTRAINT EVENT_ID PRIMARY KEY (event_id),
    constraint endDate_after_startDate check ( end_dates > start_dates )
);


CREATE TABLE Artist
(
    artist_id     NUMBER generated always as identity,
    names         VARCHAR2(150),
    surnames      VARCHAR2(150),
    stage_names   VARCHAR2(150) NOT NULL,
    nationalities number,
    CONSTRAINT ARTISTS_ID PRIMARY KEY (artist_id)
);



CREATE TABLE Genre
(
    genre_id NUMBER generated always as identity,
    names    VARCHAR2(150) unique NOT NULL,
    CONSTRAINT GENRE_ID PRIMARY KEY (genre_id)
);



CREATE TABLE Person
(
    person_id  NUMBER generated always as identity,
    names      VARCHAR2(150)        NOT NULL,
    Birthdays  DATE                 NOT NULL,
    emails     VARCHAR2(150) unique NOT NULL,
    country_id number               not null,
    CONSTRAINT person_ID PRIMARY KEY (person_id),
    CONSTRAINT email_format_check CHECK (REGEXP_LIKE(emails, '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'))
);


CREATE TABLE Song
(
    song_id      NUMBER generated always as identity,
    titles       VARCHAR2(150)          NOT NULL,
    releaseDates DATE                   NOT NULL,
    lengths      INTERVAL day TO SECOND NOT NULL,
    genre_id     NUMBER                 NOT NULL,
    bpms         NUMBER,
    CONSTRAINT SONG_ID PRIMARY KEY (song_id),
    CONSTRAINT bmp_limit CHECK (bpms <= 1000)
);


CREATE TABLE Performance
(
    artist_id            NUMBER                 NOT NULL,
    song_id              NUMBER                 NOT NULL,
    event_id             NUMBER                 NOT NULL,
    isLive               NUMBER                 NOT NULL,
    performance_duration interval day to second NOT NULL,
    CONSTRAINT PERFORMANCE_ID PRIMARY KEY (artist_id, song_id) not deferrable,
    CONSTRAINT isLive_bool check ((isLive = 0) or (isLive = 1))
);


CREATE TABLE review
(
    song_id      NUMBER NOT NULL,
    person_id    NUMBER NOT NULL,
    scores       NUMBER NOT NULL,
    Bodies       CLOB,
    review_dates DATE   NOT NULL,
    CONSTRAINT REVIEW_PK PRIMARY KEY (song_id, person_id),
    CONSTRAINT score_in_range check (scores >= 0 AND scores <= 10)
);
create table Country
(
    country_id   number primary key,
    letter_code  char(2) unique not null,
    country_name varchar(70)    not null,
    constraint letter_code_capital check ( letter_code = upper(letter_code) )
);

--FK
alter table Person
    add constraint PERSON_COUNTRY_FK
        foreign key (country_id)
            references Country (country_id)
                not deferrable;

ALTER TABLE Performance
    ADD CONSTRAINT EVENT_FK
        FOREIGN KEY (event_id)
            REFERENCES Event (event_id)
                NOT DEFERRABLE;

ALTER TABLE Performance
    ADD CONSTRAINT ARTISTS_ALBUMS_FK
        FOREIGN KEY (artist_id)
            REFERENCES Artist (artist_id)
                NOT DEFERRABLE;

ALTER TABLE Song
    ADD CONSTRAINT GENRE_SONG_FK
        FOREIGN KEY (genre_id)
            REFERENCES Genre (genre_id)
                NOT DEFERRABLE;

ALTER TABLE review
    ADD CONSTRAINT PERSON_REVIEW_FK
        FOREIGN KEY (person_id)
            REFERENCES person (person_id)
                NOT DEFERRABLE;

ALTER TABLE review
    ADD CONSTRAINT SONG_REVIEW_FK
        FOREIGN KEY (song_id)
            REFERENCES Song (song_id)
                NOT DEFERRABLE;

ALTER TABLE Performance
    ADD CONSTRAINT SONGS_PERFORMANCE_FK
        FOREIGN KEY (song_id)
            REFERENCES Song (song_id)
                NOT DEFERRABLE;

ALTER TABLE ARTIST
    ADD CONSTRAINT ARTIST_NAT_FK
        foreign key (nationalities)
            references Country (country_id)
                not deferrable