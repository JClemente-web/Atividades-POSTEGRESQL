-- ========================================
-- BASE: Atividade 3 - Questão 1
-- ========================================

DROP TABLE IF EXISTS livro;

CREATE TABLE livro (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150),
    autor VARCHAR(100),
    ano INT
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


-- ========================================
-- QUESTÃO 1: Todos os livros
-- ========================================
SELECT 
    id,
    titulo,
    autor,
    ano
FROM livro;


-- ========================================
-- QUESTÃO 4: Autores e livros
-- ========================================
SELECT 
    autor,
    titulo
FROM livro;