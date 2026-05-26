-- criação da sequence para id da tabela
create sequence sq_cinesession_idt start with 1 increment by 1;

-- criação da tabela com os dados da sessão de exibição do filme 
create table cinesession(
    idt_cinesession number default sq_cinesession_idt.NEXTVAL constraint cinesession_pk primary key,
    dat_session_time varchar2(5),
    dat_session_day date,
    idt_theater number,
    idt_movie number, 
    dat_create date default sysdate not null,
    dat_update date default null,

    constraint cinesession_ck check (dat_session_time in ('16:00', '17:00', '18:00', '19:30', '20:00', '22:00', '24:00')),
    constraint theasession_fk foreign key (idt_theater) references theater(idt_theater),
    constraint moviesession_fk foreign key (idt_movie) references movie(idt_movie)
);

-- criação de índices
create index idx_theater_movie on cinesession(idt_theater);
create index idx_movie_movie on cinesession(idt_movie);

-- criação de triggers

create or replace trigger trg_update_cinesession
    before update on cinesession for each row 
begin
    :NEW.dat_update := SYSDATE;
end;

-- comentários referentes
comment on table cinesession is 'tabela com os dados da sessão de exibição dos filmes';

comment on column cinesession.idt_cinesession is 'identificador único da tabela';
comment on column cinesession.dat_session_time is 'horário da sessão. Varia entre os valores pré-definidos pelo cinema';
comment on column cinesession.dat_session_day is 'dia em que ocorrerá a sessão';
comment on column cinesession.idt_theater is 'fk para referenciar a sala em que a sessão acontecerá';
comment on column cinesession.idt_movie is 'fk que referencia o filme que será exibido na sessão';
comment on column cinesession.dat_create is 'data de inserção dos registros na tabela';
comment on column cinesession.dat_update is 'data de atualização do registro na tabela - se necessário';
