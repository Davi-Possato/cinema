-- criação da sequence para id da tabela
create sequence sq_movie_idt start with 1 increment by 1;

-- criação da tabela
create table movie(
    idt_movie number default sq_movie_idt.NEXTVAL constraint movie primary key,
    nam_movie_portuguese varchar(30),
    nam_movie_original varchar(35) default null,
    idt_genre number,
    des_synopsis varchar(1000),
    dat_release date,
    dat_create DATE default SYSDATE not null,
    dat_update date default null,
   constraint movie_movgenr_fk foreign key (idt_genre) references movie_genre(idt_movie_genre)
);

-- 
create index idx_genre_movie on movie(idt_genre);

-- criação de triggers

create or replace trigger trg_update_movie
    before update on movie for each row 
begin
    :NEW.dat_update := SYSDATE;
end;

create or replace trigger trg_uppername_movie
    before insert or update on movie for each row 
begin
    :NEW.nam_movie_portuguese := UPPER(:NEW.nam_movie_portuguese);
    :NEW.nam_movie_original := UPPER(:NEW.nam_movie_original);
end;

-- comentários
comment on table movie is 'tabela com os dados do filme';

comment on column movie.idt_movie is 'identificador único da tabela. Vira fk na tabela de premiações - movie_award';
comment on column movie.nam_movie_portuguese is 'nome do filme em português - único';
comment on column movie.nam_movie_original is 'nome do filme em sua língua original - caso seja estrangeiro';
comment on column movie.idt_genre is 'FK para a tabela de gênero, referenciando a qual gênero o filme pertence';
comment on column movie.des_synopsis is 'sinopse do filme. Conta resumidamente a história';
comment on column movie.dat_release is 'ano de lançamento do filme';
comment on column movie.dat_create is 'data de inserção de um registro na tabela';
comment on column movie.dat_update is 'data de atualização do registro na tabela, se necessário';