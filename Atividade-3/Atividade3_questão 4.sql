-- ========================================
-- QUESTÃO 4
-- ========================================

-- Limpeza inicial
DROP TABLE IF EXISTS emprestimo;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS livro;

-- Criação das tabelas
CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100)
);

CREATE TABLE livro (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150)
);

CREATE TABLE emprestimo (
    id SERIAL PRIMARY KEY,
    usuario_id INT,
    livro_id INT,
    CONSTRAINT fk_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuario(id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_livro
        FOREIGN KEY (livro_id)
        REFERENCES livro(id)
        ON DELETE RESTRICT
);

-- Inserção de dados
INSERT INTO usuario (nome) VALUES ('João Pedro');
INSERT INTO livro (titulo) VALUES ('Harry Potter e a Pedra Filosofal');

-- Criando dependência
INSERT INTO emprestimo (usuario_id, livro_id)
VALUES (1, 1);

-- Tentativa de DELETE (erro controlado)
DO $$
BEGIN
    BEGIN
        DELETE FROM usuario WHERE id = 1;
    EXCEPTION
        WHEN SQLSTATE '23001' THEN
            RAISE NOTICE 'Erro esperado: usuário possui empréstimo vinculado.';
    END;
END $$;

-- Correção: remover o empréstimo antes de excluir o usuário
DELETE FROM emprestimo WHERE usuario_id = 1;
DELETE FROM usuario WHERE id = 1;