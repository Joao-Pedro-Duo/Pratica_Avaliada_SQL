-- 1 - Crie o banco de dados.
CREATE DATABASE IF NOT EXISTS db_loja;

USE db_loja;


-- 2 - Crie as tabelas: tb_categoria e tb_produto
CREATE TABLE tb_categoria (
	id_categoria BIGINT AUTO_INCREMENT,
	nome VARCHAR(255) NOT NULL,
    CONSTRAINT pk_categoria PRIMARY KEY (id_categoria)
);

CREATE TABLE tb_produto (
	id_produto BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    id_categoria BIGINT,
    CONSTRAINT pk_produto PRIMARY KEY (id_produto),
	CONSTRAINT fk_tb_categoria FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id_categoria)
);


-- 3 - Insira registros nas tabelas.
INSERT INTO tb_categoria (nome)
VALUES
("Eletrônicos"),
("Informática"),
("Móveis"),
("Eletrodomésticos"),
("Periféricos");

INSERT INTO tb_produto (nome, preco, id_categoria)
VALUES
("Notebook Dell", 4200.00, 2),
("Mouse Gamer", 180.00, 5),
("Teclado Mecânico", 350.00, 5),
("Geladeira Frost Free", 3200.00, 4),
("Sofá Retrátil", 2800.00, 3),
("Smart TV 50 Polegadas", 2600.00, 1),
("Monitor LG 24 Polegadas", 950.00, 2),
("Cadeira Gamer", 1200.00, 3),
("Fone Bluetooth", 299.90, 1),
("Impressora Multifuncional", 850.00, 2);


-- 4 - Liste todos os produtos.
SELECT * FROM tb_produto;


-- 5 - Filtre os produtos por preço.
SELECT * FROM tb_produto WHERE preco > 1000.00;

SELECT * FROM tb_produto WHERE preco < 500.00;


-- 6 - Atualize o preço de um produto identificando-o por uma
-- condição específica.
UPDATE tb_produto
SET preco = 3999.90
WHERE id_produto = 1;

UPDATE tb_produto
SET preco = 1800.00
WHERE id_produto = 8;


-- 7 - Remova um produto identificando-o por uma condição específica.
DELETE FROM tb_produto
WHERE id_produto = 10;


-- 8 - Crie uma consulta relacionando as tabelas de produto e categoria.
SELECT
    tb_produto.nome AS "Produto",
    tb_produto.preco AS "Preço",
    tb_categoria.nome AS "Categoria"
FROM tb_produto
INNER JOIN tb_categoria
ON tb_produto.id_categoria = tb_categoria.id_categoria;

