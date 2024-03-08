Milestone 2: Modellering
---
TOP DOWN MODELERING
---

Conceptueel Model
---

    Entiteittypes + Attributen + PK
---
- Song ( **song_id**, title, genre, bpm)
- Performance (**artists_id, song_id**, Event_id, isLive, performance_duration)
- Artist ( **artists_id**, name, surname, stage_name, nationality)
- Event(**Event_id**, location, event_start_date, event_end_date, event_name)


    Domeinen - constraints
--- 
- Song: bpm - max 1000
- Event: event_start_date < event_end_date


    Tijd 
---
- Performance: performance_duration 
- Event: event_start_date, event_end_date


    Conceptueel ERD
---

![Conceptueel Model](conceptueel.PNG)

Logisch Model
---

    Intermediërende  entiteiten
---
- Player_locations: Players - Location
- Highscores: Players - Computergames


    Logisch ERD
---

![Logisch Model](logisch.PNG)

Verschillen na Normalisatie
---
- Extra entiteit: Zipcodes
- Extra entities: Countries
- Tabel player_locations heeft gewijzigde samengestelde sleutel omdat je als speler bijvoorbeeld verschillende huureigendommen kunt hebben.
  - PK: (Player_id, location_id, startdatum)

![Finaal Model](Finaal_ERD_M2.png)

