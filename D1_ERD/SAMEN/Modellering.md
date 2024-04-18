# Milestone 2: Modellering

## TOP DOWN MODELERING

### Conceptueel Model

#### Entiteittypes + Attributen + PK

- Song ( **song_id**, title, genre_id, bpm, ReleaseDate,length)
- Performance (**artists_id, song_id**, Event_id, isLive, performance_duration)
- Artist ( **artists_id**, name, surname, stage_name, nationality)
- Event(**Event_id**, location, event_start_date, event_end_date, event_name)
- Genre(**genre_id**,name)
- Review(**song_id**,**person_id**,score,body,reviewDate)
- Review(**person_id**,name,Birthday,email,location)

#### Domeinen - constraints

- Song:
    - bpm <= 1000
    - ReleaseDate < Date.Now
- Event:
    - event_start_date < event_end_date
- review:
    - score: Range(0,10)
- Person:
    - Birthday < Date.Now
    - email must be valid

#### Tijd

- Performance: performance_duration
- Event: event_start_date, event_end_date
- Song: ReleaseDate
- Review: ReviewDate

#### Conceptueel ERD

#### Conceptueel Model S1

![Conceptueel Model S1](..%2FS1%2FM1_S1.png)

#### Conceptueel Model S2

![Conceptueel Model S2](..%2FS2%2Fdb_m1_v3.png)

### Logisch Model

#### Intermediërende  entiteiten

/

#### Logisch ERD

#### Logisch Model S1

![Logisch Model S1](..%2FS1%2FM1_S1.png)

#### Logisch Model S2

![Logisch Model S2](..%2FS2%2Fdb_m1_v3.png)

## Verschillen na Normalisatie

- Extra entiteit:
    - Song:
        - name -> song_title
        - ReleaseDate
        - lenght
        - genre -> genre_id
- Extra entities: /

[//]: # (- Tabel player_locations heeft gewijzigde samengestelde sleutel omdat je als speler bijvoorbeeld verschillende)

[//]: # (  huureigendommen kunt hebben.)

[//]: # (    - PK: &#40;Player_id, location_id, startdatum&#41;)
[Finaal Model](..%2F..%2FD2_NORMALISATIE%2FSAMEN_integratie%2Fdb_integratie_s12.pdf)
![Finaal Model](..%2F..%2FD2_NORMALISATIE%2FSAMEN_integratie%2Fdb_integratie_s12.png)
