-- criação da sequence para id da tabela
create sequence sq_theater_idt start with 1 increment by 1;

/*
criação da tabela
*/

create table theater (
    idt_theater number default sq_theater_idt.NEXTVAL constraint theater_pk primary key,
    nam_theater varchar(30),
    num_capacity int,
    dat_create date default sysdate not null,
    dat_update date default null
);

-- criação de triggers

create or replace trigger trg_update_theater
    before update on theater for each row 
begin
    :NEW.dat_update := SYSDATE;
end;

create or replace trigger trg_uppername_theater
    before insert or update on theater for each row 
begin
    :NEW.nam_theater := UPPER(:NEW.nam_theater);
end;

-- comentários

comment on table theater is 'Tabela com as informações da sala de exibição';

comment on column theater.idt_theater is 'identificador da tabela';
comment on column theater.nam_theater is 'nome da sala de teatro';
comment on column theater.num_capacity is 'número da capacidade da sala';
comment on column theater.dat_create is 'data de inserção de um registro na tabela';
comment on column theater.dat_update is 'data de atualização do registro na tabela, se necessário';
