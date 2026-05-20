create profile pr_cinema limit
    sessions_per_user 3
    failed_login_attempts 5;

create user cinema identified by 123
    default tablespace users
    temporary tablespace temp
    profile pr_cinema
;

grant create session, create table, create view, create procedure, create sequence, create trigger, create type to cinema;

grant alter session to cinema;
alter user cinema quota unlimited on users;