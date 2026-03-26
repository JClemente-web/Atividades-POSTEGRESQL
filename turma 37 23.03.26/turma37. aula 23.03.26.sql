-- SCRIPT COMPLETO FUNCIONANDO
-- =========================

CREATE SCHEMA IF NOT EXISTS aula06;

DROP TABLE IF EXISTS aula06.carac_cliente;
DROP TABLE IF EXISTS aula06.automoveis;
DROP TABLE IF EXISTS aula06.caracteristicas;
DROP TABLE IF EXISTS aula06.cliente;

-- Tabelas
CREATE TABLE aula06.cliente (
idcliente SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
cpf VARCHAR(11)
);

CREATE TABLE aula06.caracteristicas (
idcarac SERIAL PRIMARY KEY,
dscarac VARCHAR(100)
);

CREATE TABLE aula06.automoveis (
idauto SERIAL PRIMARY KEY,
modelo VARCHAR(100),
marca VARCHAR(100),
idcliente INT REFERENCES aula06.cliente(idcliente)
);

CREATE TABLE aula06.carac_cliente (
idcarac INT REFERENCES aula06.caracteristicas(idcarac),
idcliente INT REFERENCES aula06.cliente(idcliente),
PRIMARY KEY (idcarac, idcliente)
);

-- Inserts cliente
INSERT INTO aula06.cliente (nome, cpf) VALUES
('Ricardo Oliveira', '12345678900'),
('Renato Rosa', '01234875968'),
('João da Silva', '78945612300'),
('Maria das Dores', '12378945695'),
('Marcelo Amaral', '74185296385');

-- Inserts caracteristicas
INSERT INTO aula06.caracteristicas (dscarac) VALUES
('Diamante'), ('Ouro'), ('Prata'), ('Bronze');

-- Inserts relacionamento
INSERT INTO aula06.carac_cliente (idcarac, idcliente) VALUES
(1,1), (1,2), (2,1), (3,3), (4,4);

-- Inserts automoveis
INSERT INTO aula06.automoveis (modelo, marca, idcliente) VALUES
('m1', 'k1', 2),
('m2', 'k2', 2),
('m3', 'k3', 3),
('m4', 'k3', 4),
('m5', 'k4', 5);

-- Adicionando valor
ALTER TABLE aula06.automoveis ADD COLUMN valor DOUBLE PRECISION;

UPDATE aula06.automoveis SET valor = 50000 WHERE idauto = 1;
UPDATE aula06.automoveis SET valor = 54000 WHERE idauto = 2;
UPDATE aula06.automoveis SET valor = 30000 WHERE idauto = 3;
UPDATE aula06.automoveis SET valor = 70000 WHERE idauto = 4;
UPDATE aula06.automoveis SET valor = 40000 WHERE idauto = 5;

-- =========================
-- PARTE CRÍTICA (SEM ERRO)
-- =========================

-- Remove primeiro da tabela filha
DELETE FROM aula06.automoveis WHERE idcliente = 5;

-- Depois remove da tabela pai
DELETE FROM aula06.cliente WHERE idcliente = 5;

-- =========================
-- JOIN FINAL
-- =========================

SELECT
cl.idcliente,
cl.nome,
ca.idcarac,
ca.dscarac,
au.modelo,
au.marca
FROM aula06.cliente cl
LEFT JOIN aula06.carac_cliente cc ON cc.idcliente = cl.idcliente
LEFT JOIN aula06.caracteristicas ca ON ca.idcarac = cc.idcarac
LEFT JOIN aula06.automoveis au ON au.idcliente = cl.idcliente
ORDER BY cl.nome;