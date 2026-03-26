-- ===============================================
-- CRIAÇÃO DO SCHEMA
-- ===============================================
CREATE SCHEMA IF NOT EXISTS aula06;

-- ===============================================
-- CRIAÇÃO DAS TABELAS
-- ===============================================
CREATE TABLE IF NOT EXISTS aula06.cliente (
    idcliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) UNIQUE,
    apelido VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS aula06.caracteristicas (
    idcarac SERIAL PRIMARY KEY,
    dscarac VARCHAR(100) UNIQUE,
    apelido VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS aula06.automoveis (
    idauto SERIAL PRIMARY KEY,
    modelo VARCHAR(100),
    marca VARCHAR(100),
    idcliente INT REFERENCES aula06.cliente(idcliente) ON DELETE SET NULL,
    valor DOUBLE PRECISION
);

CREATE TABLE IF NOT EXISTS aula06.carac_cliente (
    idcarac INT REFERENCES aula06.caracteristicas(idcarac) ON DELETE CASCADE,
    idcliente INT REFERENCES aula06.cliente(idcliente) ON DELETE CASCADE,
    PRIMARY KEY (idcarac, idcliente)
);

-- ===============================================
-- LIMPAR TODAS AS TABELAS
-- ===============================================
TRUNCATE TABLE aula06.carac_cliente RESTART IDENTITY CASCADE;
TRUNCATE TABLE aula06.automoveis RESTART IDENTITY CASCADE;
TRUNCATE TABLE aula06.caracteristicas RESTART IDENTITY CASCADE;
TRUNCATE TABLE aula06.cliente RESTART IDENTITY CASCADE;

-- ===============================================
-- INSERÇÃO DE CLIENTES COM APELIDOS
-- ===============================================
INSERT INTO aula06.cliente (nome, cpf, apelido) VALUES
('Ricardo Oliveira', '12345678900', 'Ric'),
('Renato Rosa', '01234875968', 'Reno'),
('João da Silva', '78945612300', 'João'),
('Maria das Dores', '12378945695', 'MariaD'),
('Marcelo Amaral', '74185296385', 'MarceloA'),
('Adalberto Oliveira', '12345678901', 'Adal'),
('Jonatas Rosa', '01234875969', 'Jonatas'),
('Carlos da Silva', '78945612301', 'Carlos'),
('Joana das Dores', '12378945696', 'JoanaD'),
('Leandro Amaral', '74185296386', 'LeandroA'),
('Gil Oliveira', '12345678902', 'Gil'),
('Epaminondas Rosa', '01234875970', 'Epa'),
('Luiz da Silva', '78945612302', 'Luiz'),
('Elisa das Dores', '12378945697', 'ElisaD'),
('Felipe Amaral', '74185296387', 'FelipeA');

-- ===============================================
-- INSERÇÃO DE CARACTERÍSTICAS COM APELIDOS
-- ===============================================
INSERT INTO aula06.caracteristicas (dscarac, apelido) VALUES
('Diamante', 'DIA'),
('Ouro', 'OU'),
('Prata', 'PR'),
('Bronze', 'BR'),
('Cobre', 'CO'),
('Negativado', 'NEG');

-- ===============================================
-- INSERÇÃO NA TABELA DE LIGAÇÃO CLIENTE ↔ CARACTERÍSTICA
-- ===============================================
INSERT INTO aula06.carac_cliente (idcarac, idcliente) VALUES
(1,1), (1,2), (1,5),
(2,1), (2,10), (2,8),
(3,7), (3,11),
(4,2), (4,14), (4,15),
(4,3), (4,8), (4,4);

-- ===============================================
-- INSERÇÃO DE AUTOMÓVEIS COM VALORES
-- ===============================================
INSERT INTO aula06.automoveis (modelo, marca, idcliente, valor) VALUES
('modelo1', 'marca1', 2, 50000),
('modelo2', 'marca2', 2, 54000),
('modelo3', 'marca1', 3, 30000),
('modelo4', 'marca3', 4, 70000),
('modelo1', 'marca2', 5, 40000),
('modelo2', 'marca4', 6, 25000),
('modelo7', 'marca1', 7, 45000),
('modelo4', 'marca4', 7, 80000),
('modelo1', 'marca1', 10, 59000);

-- ===============================================
-- QUERY COMPLETA DETALHADA: CLIENTES + CARACTERÍSTICAS + CARROS + VALORES
-- ===============================================
SELECT 
    c.idcliente,
    c.nome AS cliente_nome,
    c.apelido AS cliente_apelido,
    ca.idcarac,
    ca.dscarac AS caracteristica,
    ca.apelido AS caracteristica_apelido,
    a.idauto,
    a.modelo AS carro_modelo,
    a.marca AS carro_marca,
    a.valor AS carro_valor
FROM aula06.cliente c
LEFT JOIN aula06.carac_cliente cc ON cc.idcliente = c.idcliente
LEFT JOIN aula06.caracteristicas ca ON ca.idcarac = cc.idcarac
LEFT JOIN aula06.automoveis a ON a.idcliente = c.idcliente
ORDER BY c.idcliente, ca.idcarac, a.idauto;