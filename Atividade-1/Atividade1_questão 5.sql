-- 1. Criar schema
CREATE SCHEMA IF NOT EXISTS veiculo;

-- 2. Limpar tabelas
DROP TABLE IF EXISTS veiculo.automovel;
DROP TABLE IF EXISTS veiculo.pessoa;

-- 3. Tabela Pessoa
CREATE TABLE veiculo.pessoa (
    id_pessoa SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE
);

-- 4. Tabela Automóvel
CREATE TABLE veiculo.automovel (
    id_automovel SERIAL PRIMARY KEY,
    modelo VARCHAR(100),
    placa VARCHAR(10) UNIQUE,
    id_pessoa INT,
    FOREIGN KEY (id_pessoa) REFERENCES veiculo.pessoa(id_pessoa)
);

-- 5. Teste
SELECT * FROM veiculo.pessoa;
SELECT * FROM veiculo.automovel;