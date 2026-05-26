-- criação da sequence para o identificador da tabela
create sequence sq_emplsess_idt start with 1 increment by 1;

-- criação da tabela
create table employee_session(
    idt_emplsess number default  sq_emplsess_idt.NEXTVAL constraint emplsess_pk primary key,
    idt_session number,
    idt_employee number,
    idt_function number,
    dat_create date default sysdate not null,
    dat_update date default null,

    constraint session_emplsess_fk foreign key (idt_session) references cinesession(idt_cinesession),
    constraint employee_emplsess_fk foreign key (idt_employee) references employee(idt_employee),
    constraint function_emplsess_fk foreign key (idt_function) references employee_function(idt_emplfunc)
);

-- criação de índices

create index idx_session_empsess on employee_session(idt_session);
create index idx_employee_empsess on employee_session(idt_employee);
create index idx_function_empsess on employee_session(idt_function);

-- criação de triggers

create or replace trigger trg_update_emplsess
    before update on employee_session for each row 
begin
    :NEW.dat_update := SYSDATE;
end;
        

-- comentários
comment on table employee_session is 'tabela que referencia o que o funcionário fará durante a sessão';

comment on column employee_session.idt_emplsess is 'identificador único da tabela';
comment on column employee_session.idt_session is 'fk que referencia qual é a sessão em questão - referencia a tabela cinesession';
comment on column employee_session.idt_employee is 'fk que referencia qual é o funcionário que exercerá essa função - referencia a tabela employee';
comment on column employee_session.idt_function is 'fk que referencia qual é a função que o funcionário exercerá durante a sessão - referencia a tabela employee_session';
comment on column employee_session.dat_create is 'data de inserção dos registros na tabela';
comment on column employee_session.dat_update is 'data de atualização do registro na tabela - se necessário';
