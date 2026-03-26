--Questão 1: Entidades de um Sistema Financeiro
 --Remova a tabela caso já exista (evita erro ao rodar novamente)

 DROP table if exists entidades_sistema_financeiro;

--Criação de tabela
Create table public.entidades_sistema_financeiro (
    id serial primary key,
	nome_entidade varchar (100) not null UNIQUE

 );

 --Cadastro das 10 entidades
Insert into public.entidades_sistema_financeiro (nome_entidade) values
('Cliente'),
('Conta'),
('Transacao'),
('Cartao'),
('Agencia'),
('Emprestimo'),
('Investimento'),
('Fatura'),
('Pagamento'),
('Funcionario');

--Consulta final
Select * From public.entidades_sistema_financeiro
