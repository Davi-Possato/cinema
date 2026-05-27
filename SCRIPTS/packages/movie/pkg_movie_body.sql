CREATE OR REPLACE PACKAGE BODY pkg_movie IS
    -- TABELAS MOVIE, MOVIE_GENRE E MOVIE_AWARDS

    /*
        TABELA MOVIE_GENRE
    */

    FUNCTION verify_genre(
        p_nam_movie_genre IN movie_genre.nam_genre%TYPE
    )RETURN INTEGER
    IS 
    v_verify_genre INTEGER;
    BEGIN
        select count(*) into v_verify_genre from movie_genre where nam_genre = UPPER(p_nam_movie_genre);
        return case
            when v_verify_genre > 0 then 1
            else 0
        end;
    END verify_genre;
    

    PROCEDURE validate_genre(
        p_nam_movie_genre IN movie_genre.nam_genre%TYPE
    )IS
    v_coutner_genre INTEGER;
    BEGIN
        if  p_nam_movie_genre IS NULL or length(p_nam_movie_genre) > 40 then
            RAISE_APPLICATION_ERROR(-20023, 'Insira um nome válido para o gênero');
        end if;
    END validate_genre;

    PROCEDURE insert_genre(
        p_nam_movie_genre IN movie_genre.nam_genre%TYPE
    )IS
    v_counter_genre INTEGER;
    BEGIN
        validate_genre(p_nam_movie_genre);
        v_counter_genre := verify_genre(p_nam_movie_genre);
        if v_counter_genre = 0 then
            insert into movie_genre(nam_genre) values (p_nam_movie_genre);
            commit;
        else 
            RAISE_APPLICATION_ERROR(-20024, 'O gênero já foi inserido');
        end if;
    END insert_genre;
    
    PROCEDURE delete_genre(
        p_nam_movie_genre IN movie_genre.nam_genre%TYPE
    )IS
    v_counter_genre INTEGER;
    BEGIN
        validate_genre(p_nam_movie_genre);
        v_counter_genre := verify_genre(p_nam_movie_genre);
        if v_counter_genre > 0 then
            delete from movie_genre where nam_genre = p_nam_movie_genre;
            commit;
        else 
            RAISE_APPLICATION_ERROR(-20025, 'Esse gênero ainda não foi cadastrado');
        end if;
    END delete_genre;
    
    FUNCTION get_genre(
        p_nam_movie_genre IN movie_genre.nam_genre%TYPE
    )RETURN movie_genre%ROWTYPE
    IS
    v_genre movie_genre%ROWTYPE;
    BEGIN
        select idt_movie_genre, nam_genre, dat_create, dat_update into v_genre from movie_genre where nam_genre = UPPER(p_nam_movie_genre);
        return v_genre;
    EXCEPTION
        when no_data_found then
            RAISE_APPLICATION_ERROR(-20025, 'Esse gênero ainda não foi cadastrado');
    END get_genre;

    /*
        TABELA MOVIE
    */


    FUNCTION verify_movie(
        p_nam_movie_portuguese IN movie.nam_movie_portuguese%TYPE,
        p_dat_releate IN movie.dat_release%TYPE
    ) RETURN INTEGER
    IS 
    v_verify_movie INTEGER;
    BEGIN
        SELECT COUNT(*) into v_verify_movie FROM MOVIE where nam_movie_portuguese = UPPER(p_nam_movie_portuguese) AND dat_release = p_dat_releate;
        RETURN CASE
            when v_verify_movie > 0 then 1
            else 0
        end;
    END verify_movie;

    PROCEDURE validate_movie (
        p_nam_movie_portuguese IN movie.nam_movie_portuguese%TYPE,
        p_nam_movie_original IN movie.nam_movie_original%TYPE DEFAULT NULL,
        p_idt_genre IN movie.idt_genre%TYPE,
        p_des_synopsis IN movie.des_synopsis%TYPE,
        p_dat_release IN movie.dat_release%TYPE
    )IS 
    v_counter_genre INTEGER;
    BEGIN
        
        if p_nam_movie_portuguese IS NULL OR length(p_nam_movie_portuguese) < 1 OR length(p_nam_movie_portuguese) > 30 then
            RAISE_APPLICATION_ERROR(-20026, 'INSIRA UM NOME VÁLIDO PARA O FILME');
        elsif p_nam_movie_original IS NOT NULL then
            if length(p_nam_movie_original) < 1 OR length(p_nam_movie_original) > 30 then
                RAISE_APPLICATION_ERROR(-20026, 'INSIRA UM NOME VÁLIDO PARA O FILME (original)');
            end if;
        elsif p_idt_genre IS NULL or p_idt_genre < 1 then
            RAISE_APPLICATION_ERROR(-20027, 'Insira um gênero de filme válido');
        elsif p_des_synopsis IS NULL or length(p_des_synopsis) > 1000 or length(p_des_synopsis) < 25 then
                RAISE_APPLICATION_ERROR(-20026, 'INSIRA UMA SINOPSE VÁLIDA');
        end if;

        select count(*) into v_counter_genre from movie_genre where idt_movie_genre = p_idt_genre;
        if v_counter_genre < 0 then
            RAISE_APPLICATION_ERROR(-20028, 'O gênero de filme indicado não existe');
        end if;
    END validate_movie;
    

    PROCEDURE insert_movie(
        p_nam_movie_portuguese IN movie.nam_movie_portuguese%TYPE,
        p_nam_movie_original IN movie.nam_movie_original%TYPE DEFAULT NULL,
        p_idt_genre IN movie.idt_genre%TYPE,
        p_des_synopsis IN movie.des_synopsis%TYPE,
        p_dat_release IN movie.dat_release%TYPE
    )IS 
    v_counter_movie INTEGER;
    BEGIN
        validate_movie(p_nam_movie_portuguese, p_nam_movie_original, p_idt_genre, p_des_synopsis, p_dat_release);
        v_counter_movie := verify_movie(p_nam_movie_portuguese, p_dat_release);
        if v_counter_movie = 0 then
            insert into movie(nam_movie_portuguese, nam_movie_original, idt_genre, des_synopsis, dat_release) values (p_nam_movie_portuguese, p_nam_movie_original, p_idt_genre, p_des_synopsis, p_dat_release);
            commit;
        else
            RAISE_APPLICATION_ERROR(-20029, 'O filme já foi inserido ou houve problemas com as suas informações');
        end if;
    END insert_movie;
        
    PROCEDURE delete_movie(
        p_nam_movie_portuguese IN movie.nam_movie_portuguese%TYPE,
        p_dat_release IN movie.dat_release%TYPE
        )IS
        v_counter_movie INTEGER;
    BEGIN
        v_counter_movie := verify_movie(p_nam_movie_portuguese, p_dat_release);
        if v_counter_movie > 0 then
            delete from movie where nam_movie_portuguese = p_nam_movie_portuguese AND dat_release = p_dat_release;
            commit;
        else
            RAISE_APPLICATION_ERROR(-20030, 'O filme não existe');
        end if;
    END delete_movie;

    FUNCTION get_movie(
        p_nam_movie_portuguese IN movie.nam_movie_portuguese%TYPE,
        p_dat_release IN movie.dat_release%TYPE
    ) RETURN movie%ROWTYPE
    IS 
    v_movie movie%ROWTYPE;
    BEGIN
        select distinct idt_movie, nam_movie_portuguese, nam_movie_original, idt_genre, des_synopsis, dat_release, dat_create, dat_update into v_movie from movie where nam_movie_portuguese = UPPER(p_nam_movie_portuguese) AND dat_release = p_dat_release;
        return v_movie;
    EXCEPTION
        when no_data_found then
            RAISE_APPLICATION_ERROR(-20030, 'O filme não existe');
    END get_movie;

     /*
        TABELA MOVIE_AWARD
    */

    FUNCTION verify_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE
    )RETURN INTEGER
    IS
    v_verify_award INTEGER;
    BEGIN
        select count(*) into v_verify_award from movie_award where nam_award = UPPER(p_nam_award) AND dat_award = p_dat_award;
        return case 
            when v_verify_award > 0 then 1
            else 0
        end;
    END verify_award;

    PROCEDURE validate_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE,
        p_idt_winner IN movie_award.idt_winner%TYPE
    )IS
    v_counter_award INTEGER;
    BEGIN 
        case
            when p_nam_award IS NULL OR length(p_nam_award) > 100 or length(p_nam_award) < 1 then
                RAISE_APPLICATION_ERROR(-20031, 'Insira um nome válido para o prêmio');
            when p_dat_award IS NULL or p_dat_award > SYSDATE then
                RAISE_APPLICATION_ERROR(-20031, 'Insira uma data válida para o prêmio');
            when p_idt_winner IS NULL or p_idt_winner < 1 then
                RAISE_APPLICATION_ERROR(-20031, 'Insira um filme válido');
        else null;
        end case;

        select count(*) into v_counter_award from movie where idt_movie = p_idt_winner;
        if v_counter_award < 1 then
            RAISE_APPLICATION_ERROR(-20032, 'O filme ganhador ainda não foi inserido');
        end if;
    END;

    PROCEDURE insert_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE,
        p_idt_winner IN movie_award.idt_winner%TYPE
    )IS 
    v_counter_award INTEGER;
    BEGIN
        validate_award(p_nam_award, p_dat_award, p_idt_winner);
        v_counter_award := verify_award(p_nam_award, p_dat_award);
        if v_counter_award > 0 then
            RAISE_APPLICATION_ERROR(-20033, 'O prêmio já foi inserido');
        else 
            insert into movie_award (nam_award, dat_award, idt_winner) values(p_nam_award, p_dat_award, p_idt_winner);
            commit;
        end if;
    END insert_award;

    PROCEDURE update_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE,
        p_idt_winner IN movie_award.idt_winner%TYPE
    )IS 
    v_counter_award INTEGER;
    BEGIN
        validate_award(p_nam_award, p_dat_award, p_idt_winner);
        v_counter_award := verify_award(p_nam_award, p_dat_award);
        if v_counter_award = 0 then
            RAISE_APPLICATION_ERROR(-20034, 'O prêmio ainda não foi inserido');
        else 
            update movie_award set idt_winner = p_idt_winner;
            commit;
        end if;
    END update_award;

    PROCEDURE delete_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE        
    )IS 
    v_counter_award INTEGER;
    BEGIN
        v_counter_award := verify_award(p_nam_award, p_dat_award);
        if v_counter_award = 0 then
            RAISE_APPLICATION_ERROR(-20034, 'O prêmio ainda não foi inserido');
        else 
            delete from movie_award where nam_award = p_nam_award AND dat_award = p_dat_award;
            commit;
        end if;
    END delete_award;

    FUNCTION get_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE 
    )RETURN movie_award%ROWTYPE
    IS
    v_award movie_award%ROWTYPE;
    BEGIN
        select idt_movie_award, nam_award, dat_award, idt_winner, dat_create, dat_update into v_award from movie_award where nam_award = UPPER(p_nam_award) AND dat_award = p_dat_award;
        return v_award;
    EXCEPTION
        when no_data_found then
            RAISE_APPLICATION_ERROR(-20034, 'O prêmio ainda não foi inserido');
    END get_award;
END pkg_movie;