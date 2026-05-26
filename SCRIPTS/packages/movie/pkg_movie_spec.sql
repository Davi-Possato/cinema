CREATE OR REPLACE PACKAGE pkg_movie IS
    -- TABELAS MOVIE, MOVIE_GENRE E MOVIE_AWARDS

    /*
    TABELA MOVIE_GENRE
    */

    PROCEDURE insert_genre(
        p_nam_movie_genre IN movie_genre.nam_genre%TYPE
    );

    PROCEDURE delete_genre(
        p_nam_movie_genre IN movie_genre.nam_genre%TYPE
    );

    FUNCTION get_genre(
        p_nam_movie_genre IN movie_genre.nam_genre%TYPE
    )RETURN movie_genre%ROWTYPE;

    /*
    TABELA MOVIE
    */

    PROCEDURE insert_movie (
        p_nam_movie_portuguese IN movie.nam_movie_portuguese%TYPE,
        p_nam_movie_original IN movie.nam_movie_original%TYPE DEFAULT NULL,
        p_idt_genre IN movie.idt_genre%TYPE,
        p_des_synopsis IN movie.des_synopsis%TYPE,
        p_dat_release IN movie.dat_release%TYPE
    );

    PROCEDURE delete_movie(
        p_nam_movie_portuguese IN movie.nam_movie_portuguese%TYPE,
        p_dat_release IN movie.dat_release%TYPE
    );

    FUNCTION get_movie(
        p_nam_movie_portuguese IN movie.nam_movie_portuguese%TYPE,
        p_dat_release IN movie.dat_release%TYPE
    )RETURN movie%ROWTYPE;

    /*
    TABELA MOVIE_AWARDS
    */

    PROCEDURE insert_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE,
        p_idt_winner IN movie_award.idt_winner%TYPE
    );

    PROCEDURE delete_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE
    );

     PROCEDURE update_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE,
        p_idt_winner IN movie_award.idt_winner%TYPE
    );

    FUNCTION get_award(
        p_nam_award IN movie_award.nam_award%TYPE,
        p_dat_award IN movie_award.dat_award%TYPE
    )RETURN movie_award%ROWTYPE;

END pkg_movie;