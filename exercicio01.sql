-- Criação do banco de dados
CREATE DATABASE db_cursos;

-- Utilizando o banco de dados
USE db_cursos;

-- Criação da tabela curso
CREATE TABLE tb_curso (
    id_curso INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    carga_horaria INT
);

-- Criação da tabela aluno
CREATE TABLE tb_aluno (
    id_aluno INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    idade INT,
    id_curso INT,
    FOREIGN KEY (id_curso) REFERENCES tb_curso(id_curso)
);

-- Adicionando os cursos
INSERT INTO tb_curso (nome, carga_horaria) VALUES
("Java", 400),
("Python", 300),
("Banco de Dados", 250),
("HTML e CSS", 200),
("JavaScript", 350),
("C#", 300),
("PHP", 280),
("Redes", 220),
("Segurança da Informação", 260),
("UX Design", 180);

-- Adicionando os alunos
INSERT INTO tb_aluno (nome, idade, id_curso) VALUES
("Ana", 20, 1),
("Bruno", 17, 2),
("Carlos", 22, 3),
("Daniela", 19, 4),
("Eduardo", 16, 5),
("Fernanda", 21, 6),
("Gabriel", 18, 7),
("Helena", 23, 8),
("Igor", 15, 9),
("Juliana", 20, 10);

-- Listar
SELECT * FROM tb_curso;
SELECT * FROM tb_aluno;

-- Alunos maiores de idade
SELECT * FROM tb_aluno WHERE idade >= 18;

-- Atualizando dado
UPDATE tb_aluno
SET idade = 21
WHERE id_aluno = 1;

-- Removendo dado
DELETE FROM tb_aluno
WHERE nome = "Igor";

-- Inner Join
SELECT 
    tb_aluno.nome AS Aluno,
    tb_aluno.idade AS Idade,
    tb_curso.nome AS Curso,
    tb_curso.carga_horaria AS "Carga Horária"
FROM tb_aluno
INNER JOIN tb_curso
ON tb_aluno.id_curso = tb_curso.id_curso;