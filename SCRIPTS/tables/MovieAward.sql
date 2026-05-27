-- criação da sequence para id da tabela
create sequence sq_movieaward_idt start with 1 increment by 1;

/*
criação da tabela. O campo idt_winner é uma fk para a tabela movie e referencia o filme que recebeu a premiação, uma vez que a relação de filmes pra prêmios é 1:N
*/

create table movie_award(
    idt_movie_award number default sq_movieaward_idt.nextval constraint movie_award_pk primary key,
    nam_award varchar(100),
    dat_award date,
    idt_winner number,
    dat_create date default sysdate not null,
    dat_update date default null,
    
    constraint award_movie_fk foreign key (idt_winner) references movie(idt_movier)
);
-- criação de índices
create index idx_movie_award on movie_award(idt_winner);

-- criação de triggers

create or replace trigger trg_update_moviaward
    before update on movie_award for each row 
begin
    :NEW.dat_update := SYSDATE;
end;

create or replace trigger trg_uppername_movieaward
    before insert or update on movie_award for each row 
begin
    :NEW.nam_award := UPPER(:NEW.nam_award);
end;


-- comentários
comment on table movie_award is 'tabela com os prêmios recebidos por um filme';

comment on column movie_award.idt_movie_award is 'identificador único da tabela';
comment on column movie_award.nam_award is 'nome do prêmio';
comment on column movie_award.dat_award is 'ano em que aconteceu a premiação';
comment on column movie_award.idt_winner is 'fk para a tabela movie - referencia o filme que recebeu o prêmio em questão';
comment on column movie_award.dat_create is 'data de inserção de um registro na tabela';
comment on column movie_award.dat_update is 'data de atualização do registro na tabela, se necessário';