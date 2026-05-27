-- tabelas employee, employee_function e employee_session

CREATE OR REPLACE PACKAGE BODY pkg_employee IS
    
    /*
    TABELA EMPLOYEE
    */

    FUNCTION verify_employee (
        p_cod_work_card IN employee.cod_work_card%TYPE
    ) RETURN INTEGER
    IS
        v_counter_cod_work INTEGER;
    BEGIN
        SELECT COUNT(*)
        INTO v_counter_cod_work
        FROM employee e
        WHERE e.cod_work_card = p_cod_work_card;
        
        RETURN CASE 
            WHEN v_counter_cod_work > 0 THEN 1
            ELSE 0
        END; -- CORREÇÃO: Faltava o ";" aqui
    END verify_employee; -- CORREÇÃO: Boa prática fechar com o nome da função

    PROCEDURE validate_employee(
        p_cod_work_card IN employee.cod_work_card%TYPE,
        p_num_payment IN employee.num_payment%TYPE     
    ) IS
    BEGIN
        if p_cod_work_card IS NULL THEN
            RAISE_APPLICATION_ERROR(-20001, 'A inserção do código da carteira de trabalho é obrigatório');
        elsif length(p_cod_work_card) > 11 THEN
            RAISE_APPLICATION_ERROR(-20002, 'O código da carteira de trabalho deve ter no máximo 11 caracteres');
        end if;
        
        if p_num_payment IS NULL or p_num_payment <= 0 then
            RAISE_APPLICATION_ERROR(-20003, 'O funcionário deve possuir um salário positivo');
        end if;
    END validate_employee;

    PROCEDURE insert_employee(
        p_cod_work_card IN employee.cod_work_card%TYPE,
        p_nam_employee IN employee.nam_employee%TYPE,
        p_num_payment IN employee.num_payment%TYPE,
        p_dat_admission in employee.dat_admission%TYPE
    ) IS
        v_verify_employee INTEGER;
    BEGIN 
        -- CORREÇÃO: Removido p_nam_employee da chamada, pois validate_employee só aceita 2 parâmetros
        validate_employee(p_cod_work_card, p_num_payment);
        
        v_verify_employee := verify_employee(p_cod_work_card);
        
        if v_verify_employee > 0 then
            RAISE_APPLICATION_ERROR (-20004, 'Você está tentando inserir um funcionário que já está cadastrado');
        elsif p_nam_employee IS NULL then 
            RAISE_APPLICATION_ERROR(-20005, 'A inserção do nome é obrigatória');
        else
            INSERT INTO employee(
                cod_work_card,
                nam_employee,
                num_payment,
                dat_admission
            ) values (
                p_cod_work_card,
                p_nam_employee,
                p_num_payment,
                p_dat_admission
            );
            -- Nota: Recomenda-se remover o commit de dentro do pacote
            commit;
        end if;
    END insert_employee;

    PROCEDURE update_employee(
        p_cod_work_card IN employee.cod_work_card%TYPE,
        p_num_payment IN employee.num_payment%TYPE
    )IS
        v_verify_employee INTEGER;
    BEGIN
        validate_employee(p_cod_work_card, p_num_payment);
        v_verify_employee := verify_employee(p_cod_work_card);
        
        if v_verify_employee = 0 then  
            RAISE_APPLICATION_ERROR(-20006, 'FUNCIONÁRIO NÃO CADASTRADO');
        else 
            update employee 
            set num_payment = p_num_payment, 
                dat_update = SYSDATE 
            where cod_work_card = p_cod_work_card;
            commit;
        end if;
    END update_employee;

    PROCEDURE delete_employee(
        p_cod_work_card IN employee.cod_work_card%TYPE
    ) IS
        v_verify_employee INTEGER;
    BEGIN  
        v_verify_employee := verify_employee(p_cod_work_card);
        if v_verify_employee = 0 then
            RAISE_APPLICATION_ERROR(-20006, 'FUNCIONÁRIO NÃO CADASTRADO');
        else 
            delete from employee where cod_work_card = p_cod_work_card;
            commit;
        end if;
    END delete_employee;

    FUNCTION get_employee(
        p_cod_work_card IN employee.cod_work_card%TYPE
    ) RETURN employee%ROWTYPE
    IS
        v_employee employee%ROWTYPE;
    BEGIN
        SELECT idt_employee, cod_work_card, nam_employee, num_payment, dat_admission, dat_create, dat_update 
        into v_employee 
        from employee 
        where cod_work_card = p_cod_work_card;
        
        return v_employee;
    EXCEPTION
        WHEN no_data_found then
            RAISE_APPLICATION_ERROR(-20006, 'FUNCIONÁRIO NÃO CADASTRADO');
    END get_employee;        

    /*
    TABELA EMPLOYEE_FUNCTION
    */

    FUNCTION verify_employee_function (
        p_nam_function IN EMPLOYEE_FUNCTION.NAM_FUNCTION%TYPE
    ) RETURN INTEGER
    IS
        v_counter_nam_function INTEGER;
    BEGIN
        select count(*) into v_counter_nam_function from employee_function where nam_function = UPPER(p_nam_function);
        
        RETURN CASE 
            when v_counter_nam_function > 0 then 1
            else 0
        END; -- CORREÇÃO: Em expressões de retorno, usa-se apenas "END", não "END CASE"
    END verify_employee_function;

    PROCEDURE validate_employee_function (
        p_nam_function IN EMPLOYEE_FUNCTION.NAM_FUNCTION%TYPE
    ) IS
    BEGIN
        if p_nam_function IS NULL then 
            RAISE_APPLICATION_ERROR(-20007, 'O nome da função precisa ser válido');
        elsif length(p_nam_function) > 30 then
            RAISE_APPLICATION_ERROR(-20008, 'Nome da função grande demais');
        end if;
    END validate_employee_function;
  

    PROCEDURE insert_employee_function(
        p_nam_function IN EMPLOYEE_FUNCTION.NAM_FUNCTION%TYPE
    ) IS
        v_counter_nam_function INTEGER;
    BEGIN   
        validate_employee_function(p_nam_function);
        v_counter_nam_function := verify_employee_function(p_nam_function);
        
        if v_counter_nam_function > 0 then 
                RAISE_APPLICATION_ERROR(-20008, 'Função já inserida');
        else
            INSERT INTO employee_function (nam_function) values (p_nam_function);
            commit;
        end if;
    END insert_employee_function;

    PROCEDURE delete_employee_function(
        p_nam_function IN EMPLOYEE_FUNCTION.nam_function%TYPE
    ) IS
        v_counter_nam_function INTEGER;
    BEGIN  
        validate_employee_function(p_nam_function);        
        v_counter_nam_function := verify_employee_function(p_nam_function);
        
        if v_counter_nam_function = 0 then
            RAISE_APPLICATION_ERROR(-20009, 'Função inexistente');
        else
            -- CORREÇÃO: Variável estava escrita errada (p_nam_eployee_function)
            delete from employee_function where nam_function = p_nam_function;
            commit;
        end if;
    END delete_employee_function;

    FUNCTION get_employee_function(
        p_nam_function IN EMPLOYEE_FUNCTION.nam_function%TYPE
    ) RETURN employee_function%ROWTYPE
    IS
        v_employee_function employee_function%ROWTYPE;
    BEGIN
        SELECT idt_emplfunc, nam_function, dat_create, dat_update 
        into v_employee_function 
        from employee_function 
        where nam_function = p_nam_function;
        
        return v_employee_function;
    EXCEPTION
        WHEN no_data_found then
            RAISE_APPLICATION_ERROR(-20009, 'Função inexistente');
    END get_employee_function;

    /*
    TABELA EMPLOYEE_SESSION
    */ 
    
    FUNCTION verify_employee_session (
        p_idt_cinesession IN EMPLOYEE_SESSION.IDT_SESSION%TYPE,
        p_idt_employee IN EMPLOYEE_SESSION.IDT_EMPLOYEE%TYPE,
        p_idt_function IN EMPLOYEE_SESSION.IDT_FUNCTION%TYPE
    ) RETURN INTEGER
    IS
        v_counter INTEGER;
    BEGIN
        select count(*) 
        into v_counter 
        from employee_session 
        where idt_session = p_idt_cinesession 
          AND idt_employee = p_idt_employee 
          AND idt_function = p_idt_function;
        
        return case
            when v_counter > 0 then 1
            else 0
        end;
    END verify_employee_session; 

    PROCEDURE validate_employee_session (
        p_idt_cinesession IN EMPLOYEE_SESSION.IDT_SESSION%TYPE,
        p_idt_employee IN EMPLOYEE_SESSION.IDT_EMPLOYEE%TYPE,
        p_idt_function IN EMPLOYEE_SESSION.IDT_FUNCTION%TYPE
    ) IS
        v_counter_cinesession INTEGER;
        v_counter_employee INTEGER;
        v_counter_function INTEGER;
    BEGIN   
        CASE 
            when p_idt_cinesession IS NULL OR p_idt_cinesession < 0 then
                RAISE_APPLICATION_ERROR (-20011, 'Insira um ID de sessão válido');
            when p_idt_employee IS NULL OR p_idt_employee < 0 then
                RAISE_APPLICATION_ERROR (-20011, 'Insira um ID de funcionário válido');
            when  p_idt_function IS NULL OR p_idt_function < 0 then
                RAISE_APPLICATION_ERROR (-20011, 'Insira um ID de cargo válido');
            else null;
        END case;

        SELECT count(*) into v_counter_cinesession from cinesession where idt_cinesession = p_idt_cinesession;
        SELECT count(*) into v_counter_employee from employee where idt_employee = p_idt_employee;
        SELECT count(*) into v_counter_function from employee_function where idt_emplfunc = p_idt_function;
        
        CASE
            when v_counter_cinesession = 0 then
                RAISE_APPLICATION_ERROR (-20012, 'A sessão não existe');
            when v_counter_employee = 0 then
                RAISE_APPLICATION_ERROR (-20012, 'O funcionário não existe');
            when v_counter_function = 0 then
                RAISE_APPLICATION_ERROR (-20012, 'O cargo não existe');
            else null;
        END CASE;
    END validate_employee_session;

    PROCEDURE insert_employee_session (
        p_idt_cinesession IN EMPLOYEE_SESSION.IDT_SESSION%TYPE,
        p_idt_employee IN EMPLOYEE_SESSION.IDT_EMPLOYEE%TYPE,
        p_idt_function IN EMPLOYEE_SESSION.IDT_FUNCTION%TYPE
    ) IS
        v_verify_employee_session INTEGER;
    BEGIN
        validate_employee_session(p_idt_cinesession, p_idt_employee, p_idt_function);
        v_verify_employee_session := verify_employee_session(p_idt_cinesession, p_idt_employee, p_idt_function);
        
        if v_verify_employee_session > 0 then
            RAISE_APPLICATION_ERROR(-20013, 'Esse registro já foi inserido');
        else
            INSERT INTO employee_session(idt_session, idt_employee, idt_function) 
            values (p_idt_cinesession, p_idt_employee, p_idt_function);
            commit;
        end if;
    END insert_employee_session;

    PROCEDURE delete_employee_session(
        p_idt_cinesession IN EMPLOYEE_SESSION.IDT_SESSION%TYPE,
        p_idt_employee IN EMPLOYEE_SESSION.IDT_EMPLOYEE%TYPE,
        p_idt_function IN EMPLOYEE_SESSION.IDT_FUNCTION%TYPE
    )IS
        v_verify_employee_session INTEGER;
    BEGIN
        validate_employee_session(p_idt_cinesession, p_idt_employee, p_idt_function);
        v_verify_employee_session := verify_employee_session(p_idt_cinesession, p_idt_employee, p_idt_function);
        
        if v_verify_employee_session = 0 then
            RAISE_APPLICATION_ERROR(-20014, 'Esse registro não existe');
        else
            DELETE FROM employee_session 
            WHERE idt_session = p_idt_cinesession 
              AND idt_employee = p_idt_employee 
              AND idt_function = p_idt_function;
            commit;
        end if;
    END delete_employee_session;

    FUNCTION get_employee_session(
        p_idt_cinesession IN EMPLOYEE_SESSION.IDT_SESSION%TYPE,
        p_idt_employee IN EMPLOYEE_SESSION.IDT_EMPLOYEE%TYPE,
        p_idt_function IN EMPLOYEE_SESSION.IDT_FUNCTION%TYPE
    ) RETURN employee_session%ROWTYPE
    IS
        v_employee_session employee_session%ROWTYPE;
    BEGIN
        SELECT idt_emplsess, idt_session, idt_employee, idt_function, dat_create, dat_update 
        into v_employee_session 
        from employee_session 
        where idt_session = p_idt_cinesession 
          AND idt_employee = p_idt_employee 
          AND idt_function = p_idt_function;
        
        return v_employee_session;
    EXCEPTION
        WHEN no_data_found then
            RAISE_APPLICATION_ERROR(-20014, 'Esse registro não existe');
    END get_employee_session;  

END pkg_employee; -- CORREÇÃO: Adicionado o nome do pacote no fechamento
