CREATE OR REPLACE PACKAGE BODY pkg_theater IS

    FUNCTION verify_theater(
        p_nam_theater IN theater.nam_theater%TYPE
    )RETURN INTEGER
    IS
        v_counter_theater INTEGER;
    BEGIN
        select count(*) into v_counter_theater from theater where nam_theater = UPPER(p_nam_theater);
        return case
            when v_counter_theater > 0 then 1
            else 0
        end;
    END verify_theater; 

    PROCEDURE validate_theater(
        p_nam_theater IN theater.nam_theater%TYPE,
        p_num_capacity IN theater.num_capacity%TYPE
    ) IS
    BEGIN
        case
            when p_nam_theater IS NULL or length(p_nam_theater) <= 0 then
                RAISE_APPLICATION_ERROR(-20015, 'Insira um nome válido para a sala');
            when p_num_capacity IS NULL or p_num_capacity <= 0 then
                RAISE_APPLICATION_ERROR(-20015, 'Insira uma capacidade válida para a sala');
            else null;
        end case;
    END validate_theater;

    PROCEDURE insert_theater(
        p_nam_theater IN theater.nam_theater%TYPE,
        p_num_capacity IN theater.num_capacity%TYPE
    ) IS
    v_verify_theater INTEGER;
    BEGIN
        validate_theater(p_nam_theater, p_num_capacity);
        v_verify_theater := verify_theater(p_nam_theater);
        if v_verify_theater > 0 then
           RAISE_APPLICATION_ERROR(-20016, 'Essa sala já foi inserida'); 
        else
            insert into theater(nam_theater, num_capacity) values(p_nam_theater, p_num_capacity);
        end if;
    END insert_theater;

    PROCEDURE update_theater(
        p_nam_theater IN theater.nam_theater%TYPE,
        p_num_capacity IN theater.num_capacity%TYPE
    )IS
    v_verify_theater INTEGER;
    BEGIN
        validate_theater(p_nam_theater, p_num_capacity);
        v_verify_theater := verify_theater(p_nam_theater);
        if v_verify_theater = 0 then
            RAISE_APPLICATION_ERROR(-20017, 'Essa sala não existe'); 
        else
            update theater set num_capacity = p_num_capacity, dat_update = SYSDATE where nam_theater = p_nam_theater;
        end if;
    END update_theater;

    PROCEDURE delete_theater(
        p_nam_theater IN theater.nam_theater%TYPE
    )IS
    v_verify_theater INTEGER;
    BEGIN
        v_verify_theater := verify_theater(p_nam_theater);
        if v_verify_theater = 0 then
            RAISE_APPLICATION_ERROR(-20017, 'Essa sala não existe'); 
        else
            delete from theater where nam_theater = p_nam_theater;
            commit;
        end if;
    END delete_theater;

    FUNCTION get_theater(
        p_nam_theater IN theater.nam_theater%TYPE
    ) RETURN theater%ROWTYPE
    IS
    v_theater theater%ROWTYPE;
    BEGIN
        select distinct idt_theater, nam_theater, num_capacity, dat_create, dat_update into v_theater from theater where nam_theater = p_nam_theater;
        return v_theater;
    EXCEPTION
        when no_data_found then
            RAISE_APPLICATION_ERROR(-20017, 'Essa sala não existe');
    END get_theater;
END;