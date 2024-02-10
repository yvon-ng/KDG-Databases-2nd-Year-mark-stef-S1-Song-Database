**Team:** INF207_1_TDR_tom_anniek

 - **Name:** Tom De Reys (S1)
 - **Studentnr:** 0123456789
 - **Class:** INF207A


 - **Name:** Anniek Cornelis (S2)
 - **Studentnr:** 0123456789
 - **Class:** INF207B

**Year:** 2023-2024


S1: Onderwerp: (veel op veel)
------------------------------------
- A: Players
- B: Computergames
- C: Game_servers
- D: Game_session



S1 Relatietypes:
-------------
- Player
    - start
    - Game_session
-  Computer game
    - is played in
    - Game_Session
-  Game_session
    - is hosted on
    - Game_Server

S1 Attributen:
-----------
- A: Players
    - Player_id (PK)
    - name
    - email
    - street
    - street number
    - city
    - country
- B: Computergames
    - Game_id (PK)
    - computergame title
    - release_date
    - last updated
    - patch_title
- C: Game_servers
    - Game_server_id
    - Server_name
    - region
- D: Game_session
    - player_ID, game_id, start_date (PK)
    - player_ID (FK)
    - game_ID (FK)
    - game_server_id (FK)
    - high score
    - start_date
    - Version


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
