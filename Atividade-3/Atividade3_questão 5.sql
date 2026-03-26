-- ========================================
-- QUESTÃO 5
-- ========================================

-- Limpeza inicial
DROP TABLE IF EXISTS usuario;

-- Criação da tabela
CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100)
);

-- Inserção de dados
INSERT INTO usuario (nome) VALUES
('João Pedro'),
('Maria Clara'),
('Lucas Santos');

-- ========================
-- DELETE: remove registros específicos
-- ========================
-- Exemplo: remove apenas o usuário com id = 1
DELETE FROM usuario WHERE id = 1;

-- Verificação
SELECT * FROM usuario;

-- ========================
-- TRUNCATE: remove todos os registros de forma rápida
-- ========================
-- Usando BEGIN/ROLLBACK para não perder os dados permanentemente
BEGIN;
TRUNCATE TABLE usuario;
ROLLBACK;

-- Explicação:
-- DELETE permite remover registros específicos usando WHERE
-- TRUNCATE remove todos os registros da tabela de forma muito rápida, mas não permite WHERE
-- TRUNCATE também reinicia contadores de SERIAL (caso haja)
-- Neste exemplo, usamos ROLLBACK para não perder os dados de teste