create database db_RH;

use db_RH;

CREATE TABLE tb_funcionarios (
	id_funcionario bigint AUTO_INCREMENT,
    nome_completo varchar(255) NOT NULL,
    data_admissao date NOT NULL,
    cargo varchar(255) NOT NULL,
    salario decimal(6,2) NOT NULL,
    PRIMARY KEY(id_funcionario)
);

INSERT INTO tb_funcionarios (nome_completo, data_admissao, cargo, salario) 
VALUES 
	('Mariana Costa Ribeiro', '2023-03-10', 'Gerente de RH', 8500.00),
	('Carlos Eduardo Souza', '2024-06-15', 'Analista de Recrutamento', 4200.00),
	('Ana Beatriz Almeida', '2025-01-20', 'Assistente de DP', 2800.00),
	('Rodrigo Mendes Nunes', '2022-11-01', 'Especialista em Cargos', 6700.00),
	('Juliana Prado Dias', '2026-02-18', 'Estagiária de RH', 1500.00);
    
SELECT * FROM tb_funcionarios WHERE salario > 2000;
SELECT * FROM tb_funcionarios WHERE salario < 2000;
SELECT * FROM tb_funcionarios;
