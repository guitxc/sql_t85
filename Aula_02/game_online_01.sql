-- Criando a database
CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;


-- Criando as tabelas
CREATE TABLE tb_classes (
	id bigint AUTO_INCREMENT,
    nome_classe varchar(50) NOT NULL,
    tipo_poder varchar(50)  NOT NULL,
    descricao varchar(500)  NOT NULL,
    PRIMARY KEY (id) -- Chave Primaria
);

CREATE TABLE tb_personagens (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    nivel INT DEFAULT 1,
    classe_id BIGINT,
	FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome_classe, tipo_poder, descricao) VALUES
	('Guerreiro', 'Físico', 'Especialista em combate corpo a corpo com alta resistência e defesa.'),
	('Mago', 'Mágico', 'Usa as forças da natureza para causar danos em área devastadores.'),
	('Arqueiro', 'Físico/Distância', 'Mestre na precisão, ataca de longe com extrema velocidade.'),
	('Paladino', 'Híbrido', 'Guerreiro da luz que combina ataques físicos pesados com magias de cura.'),
	('Necromante', 'Mágico Sombrio', 'Invoca criaturas das trevas e usa maldições para drenar a vida dos inimigos.');
    
INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id) VALUES 
	('Arthur Pendragon', 2500, 3000, 45, 1),   -- Classe 1 (Guerreiro)
	('Merlin', 4500, 1500, 50, 2),             -- Classe 2 (Mago)
	('Legolas', 3200, 1800, 42, 3),            -- Classe 3 (Arqueiro)
	('Uther', 1800, 4500, 38, 4),              -- Classe 4 (Paladino)
	('Kel\'Thuzad', 4800, 1200, 48, 5),        -- Classe 5 (Necromante)
	('Grommash', 3500, 2500, 40, 1),           -- Classe 1 (Guerreiro)
	('Jaina', 1900, 1100, 25, 2),              -- Classe 2 (Mago)
	('Sylvanas', 3800, 1600, 47, 3);           -- Classe 3 (Arqueiro)
    
SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE "%c%";

SELECT * FROM tb_personagens 
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;

SELECT * FROM tb_personagens INNER JOIN tb_classes 
ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome_classe = "Arqueiro";




    
