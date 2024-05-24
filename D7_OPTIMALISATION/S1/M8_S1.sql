BEGIN
    PROJECT.PKG_SAMEN_MUZIEK.BEWIJS_M7_S1();
END;

-- het totaal aantal (in uren) een artist op een event heeft live opgetreden
SELECT /*+ NOPARALLEL(P) */ a.stage_name AS artist_name,
       e.name       AS event_name,
       ROUND(SUM(
                             EXTRACT(DAY FROM p.performance_duration) * 24 + -- 1 dag = 24 uren
                             EXTRACT(HOUR FROM p.performance_duration) +
                             EXTRACT(MINUTE FROM p.performance_duration) / 60 + -- Convert min naar uren
                             EXTRACT(SECOND FROM p.performance_duration) / 3600 -- Convert sec naar uren
                 ), 2
           )        AS total_performance_hours
FROM Performances p
         JOIN Artists a ON p.artist_id = a.artist_id
         JOIN Events e ON p.event_id = e.event_id
WHERE p.ISLIVE = 1
GROUP BY e.name, a.stage_name
ORDER BY e.name;

BEGIN
    DBMS_STATS.GATHER_TABLE_STATS('PROJECT', 'Performances');
    DBMS_STATS.GATHER_TABLE_STATS('PROJECT', 'Artists');
    DBMS_STATS.GATHER_TABLE_STATS('PROJECT', 'Events');
END;


SELECT segment_name,segment_type, sum(bytes/1024/1024) MB ,
       (select   COUNT(*) FROM PERFORMANCES) as table_count
FROM dba_segments
WHERE segment_name='PERFORMANCES'
GROUP BY segment_name,segment_type;