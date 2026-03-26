-- 1. Criar schema
CREATE SCHEMA IF NOT EXISTS ecommerce;

-- 2. Limpar tabelas
DROP TABLE IF EXISTS ecommerce.item_pedido;
DROP TABLE IF EXISTS ecommerce.pedido;
DROP TABLE IF EXISTS ecommerce.produto;
DROP TABLE IF EXISTS ecommerce.cliente;

-- 3. Tabela Cliente (1 lado)
CREATE TABLE ecommerce.cliente (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);

-- 4. Tabela Pedido (N lado)
CREATE TABLE ecommerce.pedido (
    id_pedido SERIAL PRIMARY KEY,
    data_pedido DATE,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES ecommerce.cliente(id_cliente)
);

-- 5. Tabela Produto
CREATE TABLE ecommerce.produto (
    id_produto SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2)
);

-- 6. Tabela intermediária (N:M)
CREATE TABLE ecommerce.item_pedido (
    id_item SERIAL PRIMARY KEY,
    id_pedido INT,
    id_produto INT,
    quantidade INT,
    FOREIGN KEY (id_pedido) REFERENCES ecommerce.pedido(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES ecommerce.produto(id_produto)
);

-- 7. Teste
SELECT * FROM ecommerce.cliente;
SELECT * FROM ecommerce.pedido;
SELECT * FROM ecommerce.produto;
SELECT * FROM ecommerce.item_pedido;