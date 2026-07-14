-- 1 - Crie um banco de dados.
CREATE DATABASE IF NOT EXISTS db_sistema_escolar;

USE db_sistema_escolar;


-- 2 - Crie as tabelas: tb_curso e tb_aluno
CREATE TABLE tb_curso (
	id_curso BIGINT AUTO_INCREMENT,
	nome VARCHAR(255) NOT NULL,
    carga_horaria INT NOT NULL,
    CONSTRAINT pk_curso PRIMARY KEY (id_curso)
);

CREATE TABLE tb_aluno (
	id_aluno BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    idade INT NOT NULL,
    id_curso BIGINT,
    CONSTRAINT pk_aluno PRIMARY KEY (id_aluno),
    CONSTRAINT fk_tb_curso FOREIGN KEY (id_curso) REFERENCES tb_curso(id_curso)
);


-- 3 - Insira no mínimo 10 registros em cada tabela.
INSERT INTO tb_curso (nome, carga_horaria)
VALUES
("Engenharia de Software", 3600),
("Ciência da Computação", 3200),
("Análise e Desenvolvimento de Sistemas", 2400),
("Sistemas de Informação", 3000),
("Banco de Dados", 180),
("Redes de Computadores", 200),
("Desenvolvimento Web", 160),
("Programação em Java", 120),
("Python para Data Science", 100),
("Cibersegurança", 240);

INSERT INTO tb_aluno (nome, idade, id_curso)
VALUES
("Carlos Eduardo", 22, 1),
("Ana Souza", 20, 2),
("Bruno Lima", 23, 3),
("Carla Mendes", 21, 4),
("Diego Santos", 24, 5),
("Eduarda Oliveira", 19, 6),
("Felipe Costa", 25, 7),
("Gabriela Rocha", 22, 8),
("Henrique Alves", 26, 9),
("Isabela Martins", 20, 10);


-- 4 - Liste todos os registros.
SELECT * FROM tb_curso;

SELECT* FROM tb_aluno;

SELECT *
FROM tb_aluno
INNER JOIN tb_curso
ON tb_aluno.id_aluno = tb_curso.id_curso;


-- 5 - Filtre os alunos maiores de idade.
SELECT * FROM tb_aluno WHERE idade >= 18;


-- 6 - Atualize um registro identificando-o por uma condição específica.
UPDATE tb_aluno
SET idade = 18
WHERE id_aluno = 1;


-- 7 - Remova um registro identificando-o por uma condição específica.
DELETE FROM tb_aluno
WHERE id_aluno = 10;


-- 8 - Crie uma consulta relacionando as tabelas de aluno e curso.
SELECT
	tb_aluno.nome AS "Aluno",
	tb_aluno.idade AS "Idade",
    tb_curso.nome AS "Curso",
    tb_curso.carga_horaria AS "Carga Horária"
FROM tb_aluno
INNER JOIN tb_curso
ON tb_aluno.id_curso = tb_curso.id_curso;
