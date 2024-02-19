**Team:** INF203_16_DB_mark_stef

 - **Name:** Mark Ng (S1)
 - **Studentnr:** 0162253-69
 - **Class:** INF203A


 - **Name:** Stef Brouwers (S2)
 - **Studentnr:** 0123456789
 - **Class:** INF207B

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
-  Artist
    - performs
    - Performance
-  Performance
    - is hosted on
    - Event

S1 Attributen:
-----------
- A: Song
    - Song_id (PK)
    - song_title
    - duration
    - bpm
- B: Artist
    - Artists_id (PK)
    - real_name
    - stage_name
    - nationality
- C: Event
    - Event_id (PK)
    - location
    - event_date
    - event_name
- D: Performance
    - Artists_id, Song_id (PK)
    - Event_id (FK)
    - location
    - event_date
    - event_name


S2: Onderwerp: (2 niveaus diep)
-----------------------------
- W: Genre
- X: Artists (table s1)
- Y: Followers
- Z: Reviews

S2 Relatietypes:
-------------
- Artist
  - is followed by
  - followers
- followers
  - makes
  - reviews
- review
  - is made by 
  - follower
- review
  - is about a 
  - song

S2 Attributen:
--------------
- W: Genre
    - genre_id (PK)
    - name
- X: Artists
    - artist_ID (PK)
    - Name
    - Biography
    - genre_id (FK)
- Y: Followers
    - follower_id (PK)
    - artist_id (FK)
    - name
    - birthday
    - email
    - location
- Z: Reviews
    - song_id (PK)
    - follower_id (PK)
    - Score
    - body

Samen: Extra Entiteittypes:
--------------
- Game Studio

Relatietypes:
-------------
- Computer Game
  - was made by
  - Game Studio

SAMEN Attributen:
--------------

- Game Studio
  - game studio name
  - game studio address
