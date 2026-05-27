-- criação da sequence para id da tabela movie_genre
create sequence sq_moviegenre_idt start with 1 increment by 1;

/* 
criação da tabela movie_genre. A tabela existe para garantir a confiabilidade dos dados. Ela vira uma FK na tabela descritiva do filme - 'movie
*/

create table movie_genre(
    idt_movie_genre NUMBER default sq_moviegenre_idt.NEXTVAL constraint movie_genre_pk primary key,
    nam_genre VARCHAR(40),
    dat_create DATE default SYSDATE not null,
    dat_update date default null
);

-- criação de triggers

create or replace trigger trg_update_moviegenr
    before update on movie_genre for each row 
begin
    :NEW.dat_update := SYSDATE;
end trg_update_moviegenr;

create or replace trigger trg_uppername_moviegenre
    before insert or update on movie_genre for each row 
begin
    :NEW.nam_genre := UPPER(:NEW.nam_genre);
end trg_uppername_moviegenre;

       
-- comentários referentes a tabela e as colunas

comment on table movie_genre is 'tabela com os gêneros de filme. Será referenciada na tabela movie';

comment on column movie_genre.idt_movie_genre is 'identificador único da tabela. Vira FK na tabela movie';
comment on column movie_genre.nam_genre is 'nome que identifica o gênero em questão';
comment on column movie_genre.dat_create is 'data de inserção de um registro na tabela';
comment on column movie_genre.dat_update is 'data de atualização do registro na tabela, se necessário';