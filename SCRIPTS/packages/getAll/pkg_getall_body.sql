CREATE OR REPLACE PACKAGE BODY pkg_getall IS
    FUNCTION get_all_theater RETURN t_theater_list
    IS
        v_theater t_theater_list := t_theater_list();
        CURSOR c_theaters IS
            SELECT * FROM theater;
    BEGIN
        FOR reg IN c_theaters LOOP
            v_theater.EXTEND;
            v_theater(v_theater.LAST) := reg;
        END LOOP;
        RETURN v_theater;
    END get_all_theater;

    FUNCTION get_all_employee RETURN t_employee_list
    IS
        v_employee t_employee_list := t_employee_list();
        CURSOR c_employee IS
            SELECT * FROM employee;
    BEGIN
        FOR reg IN c_employee LOOP
            v_employee.EXTEND;
            v_employee(v_employee.LAST) := reg;
        END LOOP;
        RETURN v_employee;
    END get_all_employee;

    FUNCTION get_all_movie RETURN t_movie_list
    IS
        v_movie t_movie_list := t_movie_list();
        CURSOR c_movie IS
            SELECT * FROM movie;
    BEGIN
        FOR reg IN c_movie LOOP
            v_movie.EXTEND;
            v_movie(v_movie.LAST) := reg;
        END LOOP;
        RETURN v_movie;
    END get_all_movie;

    FUNCTION get_all_session RETURN t_session_list
    IS
        v_session t_session_list := t_session_list();
        CURSOR c_session IS
            SELECT * FROM cinesession;
    BEGIN
        FOR reg IN c_session LOOP
            v_session.EXTEND;
            v_session(v_session.LAST) := reg;
        END LOOP;
        RETURN v_session;
    END get_all_session;

END pkg_getall;