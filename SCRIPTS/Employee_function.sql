-- criação da sequence para identificador da tabela
create sequence sq_emplfunc_idt start with 1 increment by 1;

-- criação da tabela. Ela vira FK na tabela employee_session
create table employee_function(
    idt_emplfunc number default sq_emplfunc_idt.NEXTVAL constraint emplfunc_pk primary key,
    nam_function varchar(30),
    dat_create date default sysdate not null,
    dat_update date default null
);

-- comentários 
comment on table employee_function is 'tabela com as funções que um funcionário pode exercer - vira fk na table employee_session';

comment on column employee_function.idt_emplfunc is 'identificador único da tabela - vira fk em employee_session';
comment on column employee_function.nam_function is 'nome da função a ser execida pelo funcionário';
comment on column employee_function.dat_create is 'data de inserção dos registros na tabela';
comment on column employee_function.dat_update is 'data de atualização do registro na tabela - se necessário';
