create or replace package body "PKG_SAMEN_MUZIEK"
as
    FUNCTION timestamp_diff(a timestamp, b timestamp)
        RETURN NUMBER IS
    BEGIN
        RETURN EXTRACT(day from (a - b)) * 24 * 60 * 60 +
               EXTRACT(hour from (a - b)) * 60 * 60 +
               EXTRACT(minute from (a - b)) * 60 +
               EXTRACT(second from (a - b));
    END;

    -- Function to generate a random element from a list
    FUNCTION generate_from_list(p_list SYS.ODCIVARCHAR2LIST) RETURN VARCHAR2 IS
        v_index PLS_INTEGER;
    BEGIN
        v_index := generate_random_number(1, p_list.COUNT);
        RETURN p_list(v_index);
    END generate_from_list;

    -- Function to generate a random genre
    FUNCTION generate_random_genre RETURN VARCHAR2 IS
        v_genres SYS.ODCIVARCHAR2LIST := SYS.ODCIVARCHAR2LIST('Rock', 'Pop', 'Jazz', 'Classical', 'Hip-Hop', 'Country', 'Blues', 'Electronic', 'Reggae', 'Folk');
    BEGIN
        RETURN generate_from_list(v_genres);
    END generate_random_genre;

    -- Function to generate a random number within a range
    FUNCTION generate_random_number(p_min IN NUMBER, p_max IN NUMBER) RETURN NUMBER IS
    BEGIN
        RETURN TRUNC(DBMS_RANDOM.VALUE(p_min, p_max));
    END generate_random_number;

    -- Function to generate a random date between a start and end date
    FUNCTION generate_random_date(p_start_date IN DATE, p_end_date IN DATE) RETURN DATE IS
        v_days_between PLS_INTEGER;
    BEGIN
        v_days_between := p_end_date - p_start_date;
        RETURN p_start_date + generate_random_number(0, v_days_between);
    END generate_random_date;


    -- Function to generate a random combination of a list and a counter
    FUNCTION generate_combination(p_list SYS.ODCIVARCHAR2LIST, p_counter IN NUMBER) RETURN VARCHAR2 IS
        v_random_element VARCHAR2(100);
    BEGIN
        v_random_element := generate_from_list(p_list);
        RETURN v_random_element || TO_CHAR(p_counter);
    END generate_combination;

END "PKG_SAMEN_MUZIEK";