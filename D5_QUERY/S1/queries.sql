--constraint bewijs
--valid song bpm constraint
INSERT INTO SONG (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Song Test', TO_DATE('2018-08-21', 'YYYY-MM-DD'),
        INTERVAL '6:24' MINUTE TO SECOND, 98, 7575);

--valid event start date/end date constraint
INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Wireless Festival', TO_DATE('2028-12-12', 'YYYY-MM-DD'),
        TO_DATE('2024-07-03', 'YYYY-MM-DD'),'London, England');