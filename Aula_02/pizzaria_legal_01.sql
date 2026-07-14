CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

DROP TABLE tb_pizzas;
DROP TABLE tb_categorias;

CREATE TABLE tb_categorias (
	id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(50),
    descricao VARCHAR(255),
    PRIMARY KEY(id)
);

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,          -- Ex: Calabresa, Marguerita
    ingredientes VARCHAR(255) NOT NULL,  -- Ex: Molho, muçarela, calabresa fatiada e cebola
    preco DECIMAL(8,2) NOT NULL,         -- Uso de DECIMAL para trabalhar com valores monetários (Ex: 45.90)
    borda_recheada BOOLEAN,              -- TRUE (1) ou FALSE (0) para saber se tem borda
    categoria_id BIGINT,  				 -- Chave Estrangeira
	PRIMARY KEY(id),              -- Chave Primaria
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
	('Salgada Tradicional', 'As clássicas e mais pedidas, com ingredientes tradicionais.'),
	('Salgada Especial', 'Pizzas montadas com ingredientes premium e combinações exclusivas.'),
	('Doce', 'Pizzas doces com chocolates e frutas, ideais para sobremesa.'),
	('Vegetariana', 'Pizzas sem carnes, focadas em queijos, vegetais e legumes.'),
	('Vegana', 'Pizzas totalmente livres de ingredientes de origem animal.');
    
INSERT INTO tb_pizzas (nome, ingredientes, preco, borda_recheada, categoria_id) VALUES
	('Mussarela', 'Molho de tomate, queijo mussarela e orégano fresco.', 39.90, FALSE, 1),      -- Tradicional
	('Calabresa', 'Molho, mussarela, calabresa fatiada, cebola e azeitonas.', 42.50, TRUE, 1), -- Tradicional
	('Pepperoni', 'Molho, mussarela especial e dupla camada de pepperoni.', 55.00, TRUE, 2),   -- Especial
	('Camarão', 'Molho, mussarela, camarões grandes refogados e catupiry.', 89.90, TRUE, 2),   -- Especial
	('Sensação', 'Chocolate ao leite derretido com fatias de morango fresco.', 48.00, FALSE, 3),-- Doce
	('Prestígio', 'Chocolate ao leite coberto com coco ralado fresco.', 45.00, TRUE, 3),       -- Doce
	('Quatro Queijos', 'Mussarela, provolone, parmesão e gorgonzola.', 52.00, TRUE, 4),        -- Vegetariana
	('Brócolis com Alho', 'Molho, brócolis ninja, alho frito e requeijão vegan.', 60.00, FALSE, 5); -- Vegana

SELECT * FROM tb_pizzas WHERE preco > 45.00;

SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE "%m%";

SELECT * FROM tb_pizzas INNER JOIN tb_categorias 
ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT * FROM tb_pizzas INNER JOIN tb_categorias 
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.nome_categoria = "Doce";

SELECT * FROM tb_pizzas
