--DROPs for reusing
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE Events CASCADE CONSTRAINTS PURGE';
    EXECUTE IMMEDIATE 'DROP TABLE Artists CASCADE CONSTRAINTS PURGE';
    EXECUTE IMMEDIATE 'DROP TABLE Songs CASCADE CONSTRAINTS PURGE';
    EXECUTE IMMEDIATE 'DROP TABLE Performances CASCADE CONSTRAINTS PURGE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -942 THEN
            NULL; -- Table does not exist
        ELSE
            RAISE; -- Re-raise any exception (other than table not existing)
        END IF;
END;
COMMIT;

--create statements
CREATE SEQUENCE EVENTS_EVENT_ID_SEQ;

CREATE TABLE events
(
    event_id         NUMBER        NOT NULL,
    event_name       VARCHAR2(150) NOT NULL,
    event_start_date DATE          NOT NULL,
    event_end_date   DATE          NOT NULL,
    location         VARCHAR2(150) NOT NULL,
    CONSTRAINT EVENT_ID PRIMARY KEY (event_id),
    CONSTRAINT CHECK ( event_end_date > events.event_start_date )
);


CREATE SEQUENCE ARTISTS_ARTIST_ID_SEQ;

CREATE TABLE artists
(
    artist_id   NUMBER        NOT NULL,
    name        VARCHAR2(150) NOT NULL,
    surname     VARCHAR2(150) NOT NULL,
    stagename   VARCHAR2(150),
    nationality VARCHAR2(150) NOT NULL,
    CONSTRAINT ARTISTS_ID PRIMARY KEY (artist_id)
);


CREATE TABLE songs
(
    song_id    NUMBER        NOT NULL,
    song_title VARCHAR2(150) NOT NULL,
    genre      VARCHAR2(150) NOT NULL,
    bpm        NUMBER        NOT NULL,
    CONSTRAINT SONG_ID PRIMARY KEY (song_id),
    CONSTRAINT bpm check (bpm > 0 AND bpm <= 1000)
);


CREATE TABLE performances
(
    artist_id            NUMBER    NOT NULL,
    song_id              NUMBER    NOT NULL,
    event_id             NUMBER    NOT NULL,
    isLive               NUMBER    NOT NULL,
    performance_duration TIMESTAMP NOT NULL,
    CONSTRAINT PERFORMANCE_ID PRIMARY KEY (artist_id, song_id, event_id)
);


ALTER TABLE performances
    ADD CONSTRAINT COVERS_ALBUMS_FK
        FOREIGN KEY (event_id)
            REFERENCES events (event_id)
                NOT DEFERRABLE;

ALTER TABLE performances
    ADD CONSTRAINT ARTISTS_ALBUMS_FK
        FOREIGN KEY (artist_id)
            REFERENCES artists (artist_id)
                NOT DEFERRABLE;

ALTER TABLE performances
    ADD CONSTRAINT SONGS_ALBUMS_FK
        FOREIGN KEY (song_id)
            REFERENCES songs (song_id)
                NOT DEFERRABLE;

commit;