-- criação da sequence para identificador da tabela
create sequence sq_employee_idt start with 1 increment by 1;

/*
criação da tabela com os registros dos funcionários
*/
create table employee(
    idt_employee number default sq_employee_idt.NEXTVAL constraint employee_pk primary key,
    cod_work_card char(11) constraint employee_uk01 unique,
    nam_employee varchar2(60),
    num_payment number,
    dat_admission date,
    dat_create date default sysdate not null,
    dat_update date default null
);
-- criação de índice
create index idx_nam_employee on employee(nam_employee);

-- criação de triggers

create or replace trigger trg_update_employee
    before update on employee for each row 
begin
    :NEW.dat_update := SYSDATE;
end;

create or replace trigger trg_uppername_employee
    before insert or update on employee for each row 
begin
    :NEW.nam_employee := UPPER(:NEW.nam_employee);
end;

-- comentários
comment on table employee is 'tabela com os dados dos funcionários';

comment on column employee.idt_employee is 'identificador único da tabela';
comment on column employee.cod_work_card is 'número da carteira de trabalho do funcionário';
comment on column employee.nam_employee is 'nome do funcionário';
comment on column employee.num_payment is 'salário do funcionário';
comment on column employee.dat_admission is 'data de admissão do funcionário';
comment on column employee.dat_create is 'data de inserção de um registro na tabela';
comment on column employee.dat_update is 'data de atualização do registro na tabela, se necessário';