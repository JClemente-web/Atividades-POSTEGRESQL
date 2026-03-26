
DROP TABLE IF EXISTS emprestimo;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS livro;

CREATE TABLE livro (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150),
    autor VARCHAR(100),
    ano INT
);

CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(20)
);

CREATE TABLE emprestimo (
    id SERIAL PRIMARY KEY,
    usuario_id INT,
    livro_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (livro_id) REFERENCES livro(id)
);

INSERT INTO livro (titulo, autor, ano) VALUES
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997),
('Harry Potter e a Câmara Secreta', 'J.K. Rowling', 1998),
('O Senhor dos Anéis: A Sociedade do Anel', 'J.R.R. Tolkien', 1954),
('O Senhor dos Anéis: As Duas Torres', 'J.R.R. Tolkien', 1954),
('O Senhor dos Anéis: O Retorno do Rei', 'J.R.R. Tolkien', 1955),
('A Menina que Roubava Livros', 'Markus Zusak', 2005),
('Hábitos Atômicos', 'James Clear', 2018),
('O Poder do Hábito', 'Charles Duhigg', 2012),
('1984', 'George Orwell', 1949),
('Dom Casmurro', 'Machado de Assis', 1899);

INSERT INTO usuario (nome, telefone) VALUES
('João Pedro', '21999990001'),
('Maria Clara', '21999990002'),
('Lucas Santos', '21999990003'),
('Ana Beatriz', '21999990004'),
('Carlos Eduardo', '21999990005');

UPDATE usuario
SET telefone = '21988887777'
WHERE id = 3;

INSERT INTO emprestimo (usuario_id, livro_id)
VALUES (1, 1);

-- Questão 4:
-- Não permite excluir porque o usuário está ligado à tabela emprestimo (chave estrangeira).

DELETE FROM usuario
WHERE id = 1;

-- Questão 5:
-- DELETE: remove registros específicos com WHERE.
-- TRUNCATE: remove todos os registros de forma rápida, sem filtro.