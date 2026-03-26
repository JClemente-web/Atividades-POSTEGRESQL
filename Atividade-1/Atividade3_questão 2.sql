-- ========================================
-- QUESTÃO 2
-- ========================================

DROP TABLE IF EXISTS usuario;

CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(20)
);

INSERT INTO usuario (nome, telefone) VALUES
('João Pedro', '21999990001'),
('Maria Clara', '21999990002'),
('Lucas Santos', '21999990003'),
('Ana Beatriz', '21999990004'),
('Carlos Eduardo', '21999990005');