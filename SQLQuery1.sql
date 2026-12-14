create database biblioteca5by5;
go

use biblioteca5by5;
go

create table autor(

	id_Autor char(4) NOT NULL,
	nome varchar(100) NOT NULL,
	nacionalidade varchar(50),

	constraint pk_autor primary key (id_Autor)


);

create table livro(

	id_Livro char(5) NOT NULL,
	titulo varchar(100) NOT NULL,

	constraint pk_livro primary key (id_Livro)

);

create table autorLivro(
	
	id_Autor char(4) NOT NULL,
	id_Livro char(5) NOT NULL,

	constraint pk_autor_Livro primary key(id_Autor, id_Livro),
	constraint fk_autor_Livro_autor foreign key(id_Autor) references autor(id_Autor),
	constraint fk_autor_Livro_livro foreign key(id_Livro) references livro(id_Livro)

);

create table usuario(

	cpf char(14) NOT NULL,
	nome varchar(100) NOT NULL,
	email varchar(100) NOT NULL,

	constraint pk_usuario primary key(cpf),
	constraint uk_email unique(email)
);

create table foneUsuario(

	cpf char(14) NOT NULL,
	tipo varchar(30) NOT NULL,
	numero char(11) NOT NULL,

	constraint pk_fone primary key(numero, cpf),
	constraint fk_fone_usuario foreign key(cpf) references usuario(cpf)

);


create table exemplar(

	id_exemplar int identity(1,1) NOT NULL,
	id_livro char(5) NOT NULL,

	constraint pk_exemplar primary key(id_exemplar, id_livro),
	constraint fk_exemplar_livro foreign key(id_livro) references livro(id_livro)

);

create table emprestimo(

	id_emprestimo int identity(1, 1) NOT NULL,
	cpf char(14) NOT NULL,
	id_Exemplar int NOT NULL,
	id_livro char(5) NOT NULL,
	data_emprestimo datetime not null default getdate(),
	data_prevista_devolucao date, 
	data_real_devolucao date,
	status_emprestimo varchar(20) not null default('ativo'),

	constraint pk_emprestimo primary key(id_emprestimo),
	constraint fk_emprestimo_exemplar foreign key(id_exemplar, id_livro) references exemplar(id_exemplar, id_livro),
	constraint fk_cpf_usuario foreign key(cpf) references usuario(cpf)

);

--drop database biblioteca5by5;


	create procedure sp_realizar_emprestimo
    @cpf char(14),
    @id_exemplar int,
    @id_livro char(5)
as
begin
    if exists (select id_emprestimo from emprestimo
               where id_exemplar = @id_exemplar
                 and id_livro = @id_livro
                 and data_real_devolucao is null)
    begin
        print 'Este exemplar já está emprestado.';
    end
    else
    begin
        insert into emprestimo (cpf, id_exemplar, id_livro, data_prevista_devolucao)
        values (@cpf, @id_exemplar, @id_livro, dateadd(day, 7, getdate()));
    end
end;


alter procedure sp_devolver_livro
    @id_exemplar int
as
begin
    update emprestimo
    set data_real_devolucao = getdate(),
        status_emprestimo = 'devolvido'
    where id_exemplar = @id_exemplar
      and data_real_devolucao is null;
end;

exec sp_realizar_emprestimo'123.456.789-00', 2, 'L0001';

exec sp_realizar_emprestimo'123.456.789-00', 5, 'L0001';

exec sp_devolver_livro 4;

select * from emprestimo;


