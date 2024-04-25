-- CREATE view of top_3_highest_bpm
CREATE OR REPLACE VIEW top_3_highest_bpm AS
(
SELECT s.SONG_ID,
       s.TITLE,
       s.BPM,
       EXTRACT(MINUTE FROM p.PERFORMANCE_DURATION) || ':' ||
       EXTRACT(SECOND FROM p.PERFORMANCE_DURATION) AS PERFORMANACE_DURATION,
       a.STAGE_NAME                                AS "sang by",
       e.LOCATION
FROM SONGS s
         JOIN PERFORMANCES p ON s.SONG_ID = P.SONG_ID
         JOIN ARTISTS a ON p.ARTIST_ID = a.ARTIST_ID
         JOIN EVENTS e ON p.EVENT_ID = e.EVENT_ID
ORDER BY s.BPM DESC
    FETCH FIRST 3 ROWS ONLY);

-- CREATE synoniem
CREATE PUBLIC SYNONYM top_bpm_synonym FOR top_3_highest_bpm;
GRANT SELECT ON top_3_highest_bpm TO PUBLIC;

SELECT *
FROM top_3_highest_bpm;