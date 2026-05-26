CREATE OR REPLACE PACKAGE pkg_cinesession IS
    /*
        TABELA CINESESSION (SESSION = PALAVRA RESERVADA)
    */
    PROCEDURE insert_cinesession(
        p_dat_session_time IN cinesession.dat_session_time%TYPE,
        p_dat_session_day IN cinesession.dat_session_day%TYPE,
        p_idt_theater IN cinesession.idt_theater%TYPE,
        p_idt_movie IN cinesession.idt_movie%TYPE
    );
    PROCEDURE delete_cinesession(
        p_dat_session_time IN cinesession.dat_session_time%TYPE,
        p_dat_session_day IN cinesession.dat_session_day%TYPE,
        p_idt_theater IN cinesession.idt_theater%TYPE,
        p_idt_movie IN cinesession.idt_movie%TYPE
        );
        
    FUNCTION get_cinesession(
        p_dat_session_time IN cinesession.dat_session_time%TYPE,
        p_dat_session_day IN cinesession.dat_session_day%TYPE,
        p_idt_theater IN cinesession.idt_theater%TYPE,
        p_idt_movie IN cinesession.idt_movie%TYPE
    )RETURN cinesession%ROWTYPE;

END pkg_cinesession;