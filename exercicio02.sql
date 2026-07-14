-- Criação do banco de dados
CREATE DATABASE db_empresa;

-- Utilização do banco de dados
USE db_empresa;

-- Criação da tabela departamento
CREATE TABLE tb_departamento (
    id_departamento INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100)
);

-- Criação da tabela funcionario
CREATE TABLE tb_funcionario (
    id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    salario DECIMAL(10,2),
    id_departamento INT,
    FOREIGN KEY (id_departamento) REFERENCES tb_departamento(id_departamento)
);

-- Adicionando departamento
INSERT INTO tb_departamento (nome) VALUES
("Tecnologia"),
("RH"),
("Financeiro"),
("Marketing"),
("Vendas"),
("Logística"),
("Jurídico"),
("Suporte"),
("Administrativo"),
("Operações");

-- Adicionando funcionario
INSERT INTO tb_funcionario (nome, salario, id_departamento) VALUES
("Carlos", 3500, 1),
("Ana", 2800, 2),
("Bruno", 4000, 3),
("Daniela", 3200, 4),
("Eduardo", 2500, 5),
("Fernanda", 4500, 6),
("Gabriel", 3000, 7),
("Helena", 3800, 8),
("Igor", 2200, 9),
("Juliana", 5000, 10);

-- Listar
SELECT * FROM tb_funcionario;

-- Salario maior que 3000
SELECT * FROM tb_funcionario
WHERE salario > 3000;

-- Atualizar salario
UPDATE tb_funcionario
SET salario = 4000
WHERE id_funcionario = 1;

-- Remover funcionario
DELETE FROM tb_funcionario
WHERE nome = "Igor";

-- Inner Join
SELECT 
    tb_funcionario.nome AS Funcionario,
    tb_funcionario.salario AS Salario,
    tb_departamento.nome AS Departamento
FROM tb_funcionario
INNER JOIN tb_departamento
ON tb_funcionario.id_departamento = tb_departamento.id_departamento;