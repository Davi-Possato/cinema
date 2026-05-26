CREATE OR REPLACE PACKAGE BODY pkg_cinesession IS
    
    FUNCTION verify_session (
        p_dat_session_time IN cinesession.dat_session_time%TYPE,
        p_dat_session_day IN cinesession.dat_session_day%TYPE,
        p_idt_theater IN cinesession.idt_theater%TYPE,
        p_idt_movie IN cinesession.idt_movie%TYPE
    ) RETURN INTEGER
    IS
    v_verify_session INTEGER;
    BEGIN
        select count(*) into v_verify_session from cinesession where dat_session_time = p_dat_session_time AND dat_session_day = p_dat_session_day AND idt_theater = p_idt_theater AND idt_movie = p_idt_movie;
        RETURN CASE
            when v_verify_session > 0 then 1
            else 0
        END;
    END verify_session;

    PROCEDURE validate_session(
        p_dat_session_time IN cinesession.dat_session_time%TYPE,
        p_idt_theater IN cinesession.idt_theater%TYPE,
        p_idt_movie IN cinesession.idt_movie%TYPE
    )IS
    v_counter_theater INTEGER;
    v_counter_movie INTEGER;
    BEGIN
        case
            when p_idt_theater IS NULL or p_idt_theater <= 0 then
                RAISE_APPLICATION_ERROR(-20018, 'Insira uma sala válida para a sessão');
            when  p_dat_session_time IS NULL or length( p_dat_session_time) > 5 or length( p_dat_session_time) < 0 then
                RAISE_APPLICATION_ERROR(-20018, 'Insira um horário válido pra sessão');
            when p_idt_movie IS NULL or p_idt_theater <= 0 then
                RAISE_APPLICATION_ERROR(-20018, 'Insira um filme válido para a sessão');
            else null;
        end case;
        SELECT count(*) into v_counter_theater from theater where idt_theater = p_idt_theater;
        SELECT count(*) into v_counter_movie from movie where idt_movie = p_idt_movie;

        case 
            when v_counter_theater = 0 then
                RAISE_APPLICATION_ERROR(-20019, 'A sala não existe');
            when v_counter_MOVIE = 0 then
                RAISE_APPLICATION_ERROR(-20019, 'O filme não existe');
            when  p_dat_session_time NOT IN ('16:00', '17:00', '18:00', '19:30', '20:00', '22:00', '24:00') then
                RAISE_APPLICATION_ERROR(-20020, 'Insira um horário válido para a sessão');
            else null;
        end case;
    END validate_session;

    PROCEDURE insert_cinesession(
        p_dat_session_time IN cinesession.dat_session_time%TYPE,
        p_dat_session_day IN cinesession.dat_session_day%TYPE,
        p_idt_theater IN cinesession.idt_theater%TYPE,
        p_idt_movie IN cinesession.idt_movie%TYPE
    )IS
    v_verify_session INTEGER;
    BEGIN
        validate_session(p_dat_session_time, p_idt_theater, p_idt_movie);
        v_verify_session := verify_session(p_dat_session_time, p_dat_session_day, p_idt_theater, p_idt_movie);
        if v_verify_session > 0 then
            RAISE_APPLICATION_ERROR(-20021, 'A sessão já foi registrada');
        else 
            INSERT INTO cinesession(dat_session_time, dat_session_day, idt_theater, idt_movie) values (p_dat_session_time, p_dat_session_day, p_idt_theater, p_idt_movie);
            commit;
        end if;
    END insert_cinesession;

    PROCEDURE delete_cinesession(
        p_dat_session_time IN cinesession.dat_session_time%TYPE,
        p_dat_session_day IN cinesession.dat_session_day%TYPE,
        p_idt_theater IN cinesession.idt_theater%TYPE,
        p_idt_movie IN cinesession.idt_movie%TYPE
    )IS
    v_verify_session INTEGER;
    BEGIN
        validate_session(p_dat_session_time, p_idt_theater, p_idt_movie);
        v_verify_session := verify_session(p_dat_session_time, p_dat_session_day, p_idt_theater, p_idt_movie);
        if v_verify_session = 0 then
            RAISE_APPLICATION_ERROR(-20022, 'A sessão não existe');
        else 
            delete from cinesession where dat_session_time = p_dat_session_time AND dat_session_day = p_dat_session_day AND idt_theater = p_idt_theater AND idt_movie = p_idt_movie;
            commit;
        end if;
    END delete_cinesession;

    FUNCTION get_cinesession(
        p_dat_session_time IN cinesession.dat_session_time%TYPE,
        p_dat_session_day IN cinesession.dat_session_day%TYPE,
        p_idt_theater IN cinesession.idt_theater%TYPE,
        p_idt_movie IN cinesession.idt_movie%TYPE

    )RETURN cinesession%ROWTYPE
    IS
    v_cinesession cinesession%ROWTYPE;
    BEGIN 
        select distinct idt_cinesession, dat_session_time, dat_session_day, idt_theater, idt_movie, dat_create, dat_update into v_cinesession from cinesession where dat_session_time = p_dat_session_time AND dat_session_day = p_dat_session_day AND idt_theater = p_idt_theater AND idt_movie = p_idt_movie;
        return v_cinesession;
    EXCEPTION
        when no_data_found then
            RAISE_APPLICATION_ERROR(-20022, 'A sessão não existe');
    END get_cinesession;
END pkg_cinesession;