-- 1 - Crie um banco de dados.
CREATE DATABASE IF NOT EXISTS db_empresa;

USE db_empresa;


-- 2 - Crie as tabelas: tb_departamento e tb_funcionario
CREATE TABLE tb_departamento (
    id_departamento BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
	CONSTRAINT pk_departamento PRIMARY KEY (id_departamento)
);

CREATE TABLE tb_funcionario (
    id_funcionario BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    id_departamento BIGINT,
    CONSTRAINT pk_funcionario PRIMARY KEY (id_funcionario),
	CONSTRAINT fk_tb_departamento FOREIGN KEY (id_departamento) REFERENCES tb_departamento(id_departamento)
);


-- 3 - Insira dados nas tabelas.
INSERT INTO tb_departamento (nome)
VALUES
("Recursos Humanos"),
("Financeiro"),
("Tecnologia da Informação"),
("Marketing"),
("Comercial");

INSERT INTO tb_funcionario (nome, salario, id_departamento)
VALUES
("Carlos Eduardo", 4500.00, 3),
("Ana Souza", 3200.00, 1),
("Bruno Lima", 3800.00, 2),
("Carla Mendes", 5200.00, 3),
("Diego Santos", 4100.00, 5),
("Eduarda Oliveira", 3500.00, 4),
("Felipe Costa", 6000.00, 3),
("Gabriela Rocha", 4800.00, 2),
("Henrique Alves", 3900.00, 5),
("Isabela Martins", 3300.00, 1);


-- 4 - Liste todos os funcionários.
SELECT * FROM tb_funcionario;


-- 5 - Filtre os funcionários com salário maior que um valor definido.
SELECT * FROM tb_funcionario WHERE salario > 4000.00;


-- 6 - Atualize o salário de um funcionário identificando-o por uma
-- condição específica.
UPDATE tb_funcionario
SET salario = 4000.00
WHERE id_funcionario = 2;


-- 7 - Remova um funcionário identificando-o por uma condição específica.
DELETE FROM tb_funcionario
WHERE id_funcionario = 2;


-- 8 - Crie uma consulta relacionando as tabelas de funcionário e departamento.
SELECT
	tb_funcionario.nome AS "Funcionário",
	tb_funcionario.salario AS "Salário",
    tb_departamento.nome AS "Departamento"
FROM tb_funcionario
INNER JOIN tb_departamento
ON tb_funcionario.id_departamento = tb_departamento.id_departamento;

