-- ========================================
-- QUESTÃO 3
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
('Lucas Santos', '21999990003');

-- Atualização do telefone do usuário com id = 3
UPDATE usuario
SET telefone = '21988887777'
WHERE id = 3;