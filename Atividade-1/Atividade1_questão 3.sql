-- QUESTÃO 3: Normalização com Schema

-- 1. Criar schema
CREATE SCHEMA IF NOT EXISTS financeiro;

-- 2. Remover tabelas
DROP TABLE IF EXISTS financeiro.compra;
DROP TABLE IF EXISTS financeiro.cliente;

-- 3. Tabela Cliente
CREATE TABLE financeiro.cliente (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    endereco VARCHAR(200)
);

-- 4. Tabela Compra
CREATE TABLE financeiro.compra (
    id_compra SERIAL PRIMARY KEY,
    produto VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2),
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES financeiro.cliente(id)
);

-- 5. Teste
SELECT * FROM financeiro.cliente;
SELECT * FROM financeiro.compra;