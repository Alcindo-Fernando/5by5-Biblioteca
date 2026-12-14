insert into autor values ('A001', 'Machado de Assis', 'Brasileira');
insert into livro values ('L0001', 'Dom Casmurro');
insert into autorLivro values ('A001', 'L0001');
insert into usuario values ('123.456.789-00', 'Maria', 'maria@email.com');
insert into foneUsuario values ('123.456.789-00', 'celular', '14999998888');
insert into exemplar (id_livro) values ('L0001');  
insert into exemplar (id_livro) values ('L0001');  

insert into emprestimo (cpf, id_exemplar, id_livro, data_prevista_devolucao)
values ('123.456.789-00', 1, 'L0001', dateadd(day, 7, getdate()));

--select * from emprestimo;

