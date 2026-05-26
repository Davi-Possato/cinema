CREATE OR REPLACE PACKAGE pkg_getall IS
    TYPE t_theater_list IS TABLE OF THEATER%ROWTYPE;
    TYPE t_employee_list IS TABLE OF EMPLOYEE%ROWTYPE;
    TYPE t_movie_list IS TABLE OF MOVIE%ROWTYPE;
    TYPE t_session_list IS TABLE OF CINESESSION%ROWTYPE;

    FUNCTION get_all_theater RETURN t_theater_list;
    FUNCTION get_all_employee RETURN t_employee_list;
    FUNCTION get_all_movie RETURN t_movie_list;
    FUNCTION get_all_session RETURN t_session_list;
END pkg_getall;