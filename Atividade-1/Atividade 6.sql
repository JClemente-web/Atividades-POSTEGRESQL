-- ========================================
-- LIMPEZA DO BANCO (ordem correta por FK)
-- ========================================
DROP VIEW IF EXISTS vw_historico_emprestimos;

DROP TABLE IF EXISTS emprestimo;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS livro;


-- ========================================
-- TABELA LIVRO (base da atividade 3)
-- ========================================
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
-- AULA 4 – DQL
-- ========================================

-- 1. Todos os livros
SELECT * FROM livro;

-- 2. Usuário + livro (JOIN)
SELECT 
    u.nome,
    l.titulo
FROM emprestimo e
JOIN usuario u ON e.idusuario = u.id
JOIN livro l ON e.idlivro = l.id;

-- 3. Empréstimos não devolvidos
SELECT *
FROM emprestimo
WHERE data_devolucao IS NULL;

-- 4. Autores e livros
SELECT autor, titulo
FROM livro;

-- 5. Usuários + livros (inclusive sem empréstimo)
SELECT 
    u.nome,
    l.titulo
FROM usuario u
LEFT JOIN emprestimo e ON u.id = e.idusuario
LEFT JOIN livro l ON e.idlivro = l.id;


-- ========================================
-- AULA 5 – AGREGAÇÃO
-- ========================================

-- 1. COUNT
SELECT COUNT(*) AS total_livros
FROM livro;

-- 2. AVG (tempo de empréstimo)
SELECT 
    AVG(data_devolucao - data_emprestimo) AS media_dias
FROM emprestimo;

-- 3. MIN e MAX
SELECT 
    MIN(ano) AS mais_antigo,
    MAX(ano) AS mais_recente
FROM livro;

-- 4. Empréstimos por usuário
SELECT 
    u.nome,
    COUNT(e.id) AS total_emprestimos
FROM usuario u
LEFT JOIN emprestimo e ON u.id = e.idusuario
GROUP BY u.nome;

-- 5. Livros por gênero
SELECT 
    genero,
    COUNT(*) AS total
FROM livro
GROUP BY genero;


-- ========================================
-- AULA 6 – ÍNDICES E VIEW
-- ========================================

-- 1. Índice em livro
CREATE INDEX idx_livro_titulo
ON livro (titulo);

-- 2. Índice em emprestimo
CREATE INDEX idx_emprestimo_data
ON emprestimo (data_emprestimo);

-- 3. VIEW
CREATE VIEW vw_historico_emprestimos AS
SELECT 
    u.nome AS nome_usuario,
    l.titulo AS titulo_livro,
    e.data_emprestimo,
    e.data_devolucao
FROM emprestimo e
JOIN usuario u ON e.idusuario = u.id
JOIN livro l ON e.idlivro = l.id;

-- 5. Teste de performance

-- Remove índice
DROP INDEX IF EXISTS idx_livro_titulo;

-- Sem índice
EXPLAIN ANALYZE
SELECT * FROM livro
WHERE titulo = '1984';

-- Recria índice
CREATE INDEX idx_livro_titulo
ON livro (titulo);

-- Com índice
EXPLAIN ANALYZE
SELECT * FROM livro
WHERE titulo = '1984';