-- tabelas employee, employee_function e employee_session

create or replace package pkg_employee is
    /*
    TABELA EMPLOYEE
    */

    PROCEDURE insert_employee(
        p_cod_work_card IN EMPLOYEE.COD_WORK_CARD%TYPE,
        p_nam_employee IN EMPLOYEE.NAM_EMPLOYEE%TYPE,
        p_num_payment IN EMPLOYEE.NUM_PAYMENT%TYPE,
        p_dat_admission IN EMPLOYEE.DAT_ADMISSION%TYPE
    );

    PROCEDURE update_employee(
        p_cod_work_card IN employee.cod_work_card%TYPE,
        p_num_payment IN employee.num_payment%TYPE
    );

    PROCEDURE delete_employee(
        p_cod_work_card IN EMPLOYEE.COD_WORK_CARD%TYPE
    );
    
    FUNCTION get_employee(
        p_cod_work_card IN EMPLOYEE.COD_WORK_CARD%TYPE
    ) RETURN EMPLOYEE%ROWTYPE;

    /*
    TABELA EMPLOYEE_FUNCTION
    */

    PROCEDURE insert_employee_function(
        p_nam_function IN EMPLOYEE_FUNCTION.NAM_FUNCTION%TYPE
    );

    PROCEDURE delete_employee_function(
        p_nam_function IN EMPLOYEE_FUNCTION.NAM_FUNCTION%TYPE
    );

    FUNCTION get_employee_function(
        p_nam_function IN EMPLOYEE_FUNCTION.NAM_FUNCTION%TYPE
    ) RETURN EMPLOYEE_FUNCTION%ROWTYPE;

    /*
    TABELA EMPLOYEE_SESSION
    */

    PROCEDURE insert_employee_session(
        p_idt_cinesession IN EMPLOYEE_SESSION.IDT_SESSION%TYPE,
        p_idt_employee IN EMPLOYEE_SESSION.IDT_EMPLOYEE%TYPE,
        p_idt_function IN EMPLOYEE_SESSION.IDT_FUNCTION%TYPE
    );

    PROCEDURE delete_employee_session(
        p_idt_cinesession IN EMPLOYEE_SESSION.IDT_SESSION%TYPE,
        p_idt_employee IN EMPLOYEE_SESSION.IDT_EMPLOYEE%TYPE,
        p_idt_function IN EMPLOYEE_SESSION.IDT_FUNCTION%TYPE
    );

    FUNCTION get_employee_session(
        p_idt_cinesession IN EMPLOYEE_SESSION.IDT_SESSION%TYPE,
        p_idt_employee IN EMPLOYEE_SESSION.IDT_EMPLOYEE%TYPE,
        p_idt_function IN EMPLOYEE_SESSION.IDT_FUNCTION%TYPE
    )RETURN employee_session%ROWTYPE;
    
END pkg_employee;