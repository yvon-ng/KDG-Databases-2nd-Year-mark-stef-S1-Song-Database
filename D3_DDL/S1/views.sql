-- CREATE view of top_3_highest_bpm
SELECT s.SONG_ID,
       s.TITLES,
       s.BPMS,
       EXTRACT(MINUTE FROM p.PERFORMANCE_DURATION) || ':' ||
       EXTRACT(SECOND FROM p.PERFORMANCE_DURATION) as PERFORMANACE_DURATION,
       a.STAGE_NAMES                               as "sang by",
       e.LOCATIONS
FROM SONG s
         JOIN PERFORMANCE p on s.SONG_ID = P.SONG_ID
         JOIN ARTIST a on p.ARTIST_ID = a.ARTIST_ID
         JOIN EVENT e on p.EVENT_ID = e.EVENT_ID
ORDER BY s.BPMS DESC
    FETCH FIRST 3 ROWS ONLY
;

CREATE OR REPLACE VIEW top_3_highest_bpm AS
SELECT s.SONG_ID,
       s.TITLES,
       s.BPMS,
       EXTRACT(MINUTE FROM p.PERFORMANCE_DURATION) || ':' ||
       EXTRACT(SECOND FROM p.PERFORMANCE_DURATION) as PERFORMANACE_DURATION,
       a.STAGE_NAMES                               as "sang by",
       e.LOCATIONS
FROM SONG s
         JOIN PERFORMANCE p on s.SONG_ID = P.SONG_ID
         JOIN ARTIST a on p.ARTIST_ID = a.ARTIST_ID
         JOIN EVENT e on p.EVENT_ID = e.EVENT_ID
ORDER BY s.BPMS DESC
    FETCH FIRST 3 ROWS ONLY
;

-- CREATE synoniem
CREATE PUBLIC SYNONYM top_bpm_synonym FOR top_3_highest_bpm;
GRANT SELECT ON top_3_highest_bpm TO PUBLIC;

SELECT *
FROM top_3_highest_bpm;