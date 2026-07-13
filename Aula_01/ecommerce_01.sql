CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_produtos (
    id_produto BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(100) NOT NULL,   
    categoria VARCHAR(50) NOT NULL,      
    preco DECIMAL(10, 2) NOT NULL,        
    quantidade_estoque BIGINT NOT NULL    
);

INSERT INTO tb_produtos (nome_produto, categoria, preco, quantidade_estoque)
VALUES 
	('Smartphone Galaxy S24', 'Eletrônicos', 4999.00, 15),
	('Notebook Ryzen 7 16GB', 'Informática', 3750.50, 8),
	('Teclado Mecânico RGB', 'Periféricos', 250.00, 45),
	('Monitor Gamer 24" 144Hz', 'Informática', 1199.90, 12),
	('Fone de Ouvido Bluetooth', 'Eletrônicos', 189.90, 120),
	('Cadeira Ergonômica Office', 'Móveis', 890.00, 5),
	('Mouse Óptico Sem Fio', 'Periféricos', 79.90, 85),
	('Carregador Rápido 20W', 'Acessórios', 99.00, 200);
    
select * from tb_produtos;

SELECT * FROM tb_produtos WHERE preco > 500;
SELECT * FROM tb_produtos WHERE preco < 500;
