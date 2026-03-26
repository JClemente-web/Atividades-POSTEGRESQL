-- ========================================
-- BASE: Atividade 3 - tabela livro
-- ========================================

DROP TABLE IF EXISTS emprestimo;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS livro;

CREATE TABLE livro (
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(150),
    autor VARCHAR(100),
    ano INT,
    genero VARCHAR(50)
);

INSERT INTO livro (titulo, autor, ano, genero) VALUES
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997, 'Fantasia'),
('Harry Potter e a Câmara Secreta', 'J.K. Rowling', 1998, 'Fantasia'),
('O Senhor dos Anéis: A Sociedade do Anel', 'J.R.R. Tolkien', 1954, 'Fantasia'),
('O Senhor dos Anéis: As Duas Torres', 'J.R.R. Tolkien', 1954, 'Fantasia'),
('O Senhor dos Anéis: O Retorno do Rei', 'J.R.R. Tolkien', 1955, 'Fantasia'),
('A Menina que Roubava Livros', 'Markus Zusak', 2005, 'Drama'),
('Hábitos Atômicos', 'James Clear', 2018, 'Autoajuda'),
('O Poder do Hábito', 'Charles Duhigg', 2012, 'Autoajuda'),
('1984', 'George Orwell', 1949, 'Distopia'),
('Dom Casmurro', 'Machado de Assis', 1899, 'Romance');


-- ========================================
-- TABELA USUARIO
-- ========================================
CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100)
);

INSERT INTO usuario (nome) VALUES
('João'),
('Maria'),
('Carlos'),
('Ana');


-- ========================================
-- TABELA EMPRESTIMO
-- ========================================
CREATE TABLE emprestimo (
    id SERIAL PRIMARY KEY,
    idusuario INT,
    idlivro INT,
    data_emprestimo DATE,
    data_devolucao DATE,
    FOREIGN KEY (idusuario) REFERENCES usuario(id),
    FOREIGN KEY (idlivro) REFERENCES livro(id)
);

INSERT INTO emprestimo (idusuario, idlivro, data_emprestimo, data_devolucao) VALUES
(1, 1, '2024-01-01', '2024-01-10'),
(1, 2, '2024-02-01', '2024-02-05'),
(2, 3, '2024-01-15', '2024-01-25'),
(3, 4, '2024-03-01', '2024-03-20'),
(2, 5, '2024-02-10', '2024-02-18');


-- ========================================
-- 1. COUNT - Quantidade de livros
-- ========================================
SELECT COUNT(*) AS total_livros
FROM livro;


-- ========================================
-- 2. AVG - Média de tempo de empréstimo
-- ========================================
SELECT 
    AVG(data_devolucao - data_emprestimo) AS media_dias
FROM emprestimo;


-- ========================================
-- 3. MIN e MAX - Livro mais antigo e mais recente
-- ========================================
SELECT 
    MIN(ano) AS mais_antigo,
    MAX(ano) AS mais_recente
FROM livro;


-- ========================================
-- 4. Empréstimos por usuário
-- ========================================
SELECT 
    u.nome,
    COUNT(e.id) AS total_emprestimos
FROM usuario u
LEFT JOIN emprestimo e ON u.id = e.idusuario
GROUP BY u.nome;


-- ========================================
-- 5. Livros por gênero
-- ========================================
SELECT 
    genero,
    COUNT(*) AS total_livros
FROM livro
GROUP BY genero;