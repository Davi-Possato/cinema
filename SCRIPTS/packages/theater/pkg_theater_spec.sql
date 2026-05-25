CREATE OR REPLACE PACKAGE pkg_theater IS
    /*
    TABELA movie_theater
    */
    PROCEDURE insert_theater(
        p_nam_theater IN theater.nam_theater%TYPE,
        p_num_capacity IN theater.num_capacity%TYPE
    );

    PROCEDURE update_theater(
        p_nam_theater IN theater.nam_theater%TYPE,
        p_num_capacity IN theater.num_capacity%TYPE
    );

    PROCEDURE delete_theater(
        p_nam_theater IN theater.nam_theater%TYPE
    );
    
    FUNCTION get_theater(
        p_nam_theater IN theater.nam_theater%TYPE
    ) RETURN theater%ROWTYPE;

END pkg_theater;