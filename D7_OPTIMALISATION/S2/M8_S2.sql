GRANT CREATE TABLE TO PROJECT;

BEGIN
    DBMS_STATS.GATHER_TABLE_STATS('PROJECT', 'REVIEWS');
END;


select segment_name,
       segment_type,
       sum(bytes / 1024 / 1024)          MB,
       (select COUNT(*) FROM REVIEWS) as table_count
from dba_segments
where segment_name = 'REVIEWS'
group by segment_name, segment_type;


-- overzicht van alle users en hoeveel ze gem aan een review geven
explain plan for
select P.NAME, p.EMAIL, c.COUNTRY_NAME, ROUND(avg(R.SCORE),2)
from PERSONS p
         join PROJECT.COUNTRIES C on C.COUNTRY_ID = p.COUNTRY_ID
         join PROJECT.REVIEWS R on p.PERSON_ID = R.PERSON_ID
group by P.NAME, p.EMAIL, c.COUNTRY_NAME
order by COUNTRY_NAME;


SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);


--mat view
--result of a querry so need to run mater view to update all subviews
drop materialized view MATV_AVG_REVIEW_SCORE;

CREATE MATERIALIZED VIEW matv_avg_review_score
AS
                  with allTablejoined as (
        SELECT *
        from PERSONS p
                 join PROJECT.COUNTRIES C on C.COUNTRY_ID = p.COUNTRY_ID
                 join PROJECT.REVIEWS R on p.PERSON_ID = R.PERSON_ID
        order by COUNTRY_NAME
    )

    SELECT P.NAME, p.EMAIL, c.COUNTRY_NAME, ROUND(avg(R.SCORE),2)
    from PERSONS p
             join PROJECT.COUNTRIES C on C.COUNTRY_ID = p.COUNTRY_ID
             join PROJECT.REVIEWS R on p.PERSON_ID = R.PERSON_ID
    group by P.NAME, p.EMAIL, c.COUNTRY_NAME
    order by COUNTRY_NAME;



Explain Plan for
SELECT *
FROM matv_avg_review_score;

SELECT *
FROM TABLE (DBMS_XPLAN.DISPLAY);