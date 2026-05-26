-- consultas nas tabelas 

-- TABELA DE FILMES

-- consultar todos os filmes que já foram exibidos
select distinct m.nam_movie_portuguese from movie m join cinesession c on m.idt_movie = c.idt_movie;

-- todos os filmes em cartaz (com sessões hoje ou futuras) 
select distinct m.nam_movie from movie join cinesession c on m.idt_movie = c.idt_movie where c.dat_session_day >= SYSDATE;

-- todos os filmes premiados
select distinct m.nam_movie from movie join movie_award a on m.idt_movie = a.idt_movie;


-- TABELA DE SESSÕES

-- todas as sessões de um filme específico (a volta dos que não foram);
select c.idt_session, c.dat_session_day, c.dat_session_time, c.idt_theater JOIN movie m on c.idt_movie = m.idt_movie where m.nam_movie = 'A VOLTA DOS QUE NÃO FORAM';

-- todas as sessões de uma sala (3)
select c.idt_session, c.dat_session_day, c.dat_session_time, c.idt_theater JOIN theater t on c.idt_theater = t.idt_theater where t.idt_theater = 3;

-- TABELA EMPLOYEE

-- consultar todos os funcionários que trabalharam em um dia (15 de março de 2024) 
select distinct e.nam_employee from employee e join employee_session s on e.idt_employee = s.idt_employee join cinesession c on s.idt_session = c.idt_cinesession where c.dat_session_day = TO_DATE('15/03/2024', 'dd/mm/yyyy');



-- consultar todas as procedures e functions que existem 
select object_name, object_type from user_objects where object_type in ('PROCEDURE', 'FUNCTION');


