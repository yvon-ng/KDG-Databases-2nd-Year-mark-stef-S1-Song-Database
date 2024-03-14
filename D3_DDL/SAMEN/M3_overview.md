Milestone 3: Creatie Databank en Security
---

    Identity columns
---
- Mandatory
    - A: players: player_id
    - B/X: computergames: game_id
    - Y: youtubevideos: video_id
    - Z: youtubechannels: channel_id
- other:
    - C: gameservers: server_id
    - W: videocategories: category_id
    - gamestudios: studio_id
    - Locations: location_id

      Table Counts
---
     Tablecounts
![count_result.png](screenshots%2Fcount_result.png)

Queries
--- 
    S1 @query 1: GAMESTUDIO - COMPUTERGAMES (B/X) - PLAYERS (A) - GAMESESSIONS (D) 
![S1_query1_studios_games_players.png](screenshots%2FS1_query1_studios_games_players.png)

    S1 @query 2: PLAYER (A) - GAMESERVERS (C)
![S1_query3_gameservers.png](screenshots%2FS1_query3_gameservers.png)

    S2 @query 1: COMPUTERGAMES (B/X) - youtubechannels (Y) - youtubevideos (Z) - VIDEOCATEGORIES (W)
![S2_query1_game_videos.png](screenshots%2FS2_query1_game_videos.png)

    S2 @query 2: PLAYER (A) - LOCATION - ZIPCODES
![S1_query2_player_locations.png](screenshots%2FS1_query2_player_locations.png)

Bewijs Domeinen - constraints M2
--- 

    S1
- Player: zipcodes - minimum 4 characters

![S1_bewijs_zipcodes.png](screenshots%2FS1_bewijs_zipcodes.png)

- Computergame: release_date < last_updated

![S1_bewijs_computergames_date.png](screenshots%2FS1_bewijs_computergames_date.png)

    S2
- Influencer_youtubevideo duration between 1 minute and 24 hours

![S2_bewijs_video_duration.png](screenshots%2FS2_bewijs_video_duration.png)

- Videos category name must start with a capital.

![S2_bewijs_videocategorie_name.png](screenshots%2FS2_bewijs_videocategorie_name.png)


Security
---
    S1: 
- view 
![1_view_top3.png](screenshots/S1_view_top3.png)

    S2:
- view
![S2_view_WXYZ.png](screenshots/S2_view_WXYZ.png)   

- overzicht system privileges
![dict_tab_privs.png](screenshots/dict_tab_privs.png)

- S1: 
![S1_bewijs_syn_DML_DDL.png](screenshots/S1_bewijs_syn_DML_DDL.png)

- S2:
![S2_bewijs_insertKeyPresserved.png](screenshots/S2_bewijs_insertKeyPresserved.png)