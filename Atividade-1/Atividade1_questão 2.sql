--Atividade 1 questão 2

-- 1. Criar o schema
CREATE SCHEMA IF NOT EXISTS biblioteca;

-- 2. Remover tabelas (dentro do schema)
DROP TABLE IF EXISTS biblioteca.emprestimo;
DROP TABLE IF EXISTS biblioteca.usuario;
DROP TABLE IF EXISTS biblioteca.livro;

-- 3. Criar tabelas dentro do schema

CREATE TABLE biblioteca.livro (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    editora VARCHAR(100),
    ano_publicacao INT
);

CREATE TABLE biblioteca.usuario (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefone VARCHAR(20),
    endereco VARCHAR(200)
);

CREATE TABLE biblioteca.emprestimo (
    id_emprestimo SERIAL PRIMARY KEY,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE,
    status VARCHAR(50),
    id_usuario INT
);

-- 4. Consulta
SELECT * FROM biblioteca.livro;