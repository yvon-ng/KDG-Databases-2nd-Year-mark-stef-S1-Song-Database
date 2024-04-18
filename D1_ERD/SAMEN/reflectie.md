**Team:** INF203_16_DB_mark_stef

- **Name:** Mark Ng (S1)
- **Studentnr:** 0162253-69
- **Class:** INF203A


- **Name:** Stef Brouwers (S2)
- **Studentnr:** 0160538-03
- **Class:** INF203A

**Year:** 2023-2024


S1: Onderwerp: (veel op veel)
------------------------------------

- A: Songs
- B: Artists
- C: Events
- D: Performances

S1 Relatietypes:
-------------

- Song
    - belongs to
    - Performance
- Artist
    - performs
    - Performance
- Performance
    - is hosted on
    - Event

S1 Attributen:
-----------

- A: Song
    - Song_id (PK)
    - song_title
    - genre
    - bpm
- B: Artist
    - Artists_id (PK)
    - name
    - surname
    - stage_name
    - nationality
- C: Event
    - Event_id (PK)
    - location
    - event_start_date
    - event_end_date
    - event_name
- D: Performance
    - Artists_id, Song_id (PK)
    - Event_id (FK)
    - isLive
    - performance_duration

S2: Onderwerp: (2 niveaus diep)
-----------------------------

- W: Genre
- X: Song (table s1)
- Y: Review
- Z: Person

S2 Relatietypes:
-------------

- Genre
    - Has many
    - songs
- song
    - has many
    - reviews
- review
    - is about a
    - song
- person
    - makes
    - reviews

S2 Attributen:
--------------

- W: Genre
    - genre_id (PK)
    - name
- X: Song.
    - song_ID (PK)
    - Name
    - ReleaseDate
    - Lenght
    - genre_id (FK)
- Y: Reviews
    - song_id (PK)
    - Person_id (PK)
    - Score
    - body
    - review_date
- Z: Person
    - Person_id (PK)
    - name
    - birthday
    - email
    - location