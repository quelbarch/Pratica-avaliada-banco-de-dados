-- Criação do banco de dados
CREATE DATABASE db_loja;

-- Criação do banco de dados
USE db_loja;

-- Criação da tabela categoria
CREATE TABLE tb_categoria (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100)
);

-- Criação da tabela produto
CREATE TABLE tb_produto (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id_categoria)
);

-- Adicionando categorias
INSERT INTO tb_categoria (nome) VALUES
("Informática"),
("Eletrônicos"),
("Roupas"),
("Alimentos"),
("Móveis"),
("Livros"),
("Beleza"),
("Esportes"),
("Brinquedos"),
("Automotivo");

-- Adicionando produtos
INSERT INTO tb_produto (nome, preco, id_categoria) VALUES
("Teclado", 120.00, 1),
("Mouse", 80.00, 1),
("Monitor", 900.00, 2),
("Camiseta", 50.00, 3),
("Chocolate", 10.00, 4),
("Sofá", 1500.00, 5),
("Livro de SQL", 70.00, 6),
("Perfume", 200.00, 7),
("Bola de Futebol", 90.00, 8),
("Carrinho", 60.00, 9);

-- Listar 
SELECT * FROM tb_produto;

-- Produtos com preço maior que 100
SELECT * FROM tb_produto
WHERE preco > 100;

-- Atualizar preço 
UPDATE tb_produto
SET preco = 150.00
WHERE id_produto = 1;

-- Remover produto 
DELETE FROM tb_produto
WHERE id_produto = 10;

-- Inner Join
SELECT 
    tb_produto.nome AS Produto,
    tb_produto.preco AS Preco,
    tb_categoria.nome AS Categoria
FROM tb_produto
INNER JOIN tb_categoria
ON tb_produto.id_categoria = tb_categoria.id_categoria;