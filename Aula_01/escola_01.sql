CREATE DATABASE db_escola;
USE db_escola;

CREATE TABLE tb_estudantes (
    id_estudante BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome_completo VARCHAR(100) NOT NULL,   
    data_nascimento DATE NOT NULL,         
    turma VARCHAR(10) NOT NULL,            
    nota_media DECIMAL(3, 1) NOT NULL
);

-- 3. Inserção de 8 registros (dados de teste)
INSERT INTO tb_estudantes (nome_completo, data_nascimento, turma, nota_media) 
VALUES 
	('Ana Clara Mendonça', '2012-05-14', '7º Ano A', 8.5),
	('Bruno Henrique Silva', '2011-11-22', '8º Ano B', 6.2),
	('Gabriela Costa Rezende', '2013-02-03', '6º Ano C', 9.8),
	('Lucas Gabriel Santos', '2010-08-19', '9º Ano A', 5.5),
	('Mariana Souza Lima', '2012-07-31', '7º Ano A', 7.0),
	('Pedro Augusto Duarte', '2011-04-12', '8º Ano B', 4.8),
	('Beatriz Rocha Vieira', '2010-12-05', '9º Ano B', 8.9),
	('Felipe Antunes Melo', '2013-10-25', '6º Ano A', 3.5);
    
SELECT * FROM tb_estudantes;

SELECT * FROM tb_estudantes WHERE nota_media > 7.0;

SELECT * FROM tb_estudantes WHERE nota_media < 7.0;