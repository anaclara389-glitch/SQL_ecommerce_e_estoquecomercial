-- Active: 1778697418307@@mysql-1c959a5e-estudante-af5b.h.aivencloud.com@18971@ecommerce
INSERT INTO categoria (nome, descricao) VALUES 
('Eletrônicos', 'Dispositivos eletrônicos, gadgets e acessórios de tecnologia.'),
('Livros', 'Livros físicos e digitais de diversos gêneros.'),
('Casa e Cozinha', 'Utensílios domésticos, decoração e eletrodomésticos.'),
('Vestuário', 'Roupas, calçados e acessórios de moda.'),
('Esportes', 'Artigos esportivos e equipamentos para atividades físicas.');

INSERT INTO produto (nome, descricao, preco, estoque, categoria_id) VALUES 
('Smartphone X', '128GB, Tela OLED', 2500.00, 50, 1),
('Fone Bluetooth', 'Cancelamento de ruído', 350.50, 120, 1),
('Guia do Mochileiro', 'Ficção científica', 42.90, 30, 2),
('Código Limpo', 'Desenvolvimento software', 85.00, 15, 2),
('Cafeteira Elétrica', 'Capacidade 30 xícaras', 189.90, 25, 3),
('Jogo de Panelas', '5 peças antiaderentes', 450.00, 10, 3),
('Camiseta Algodão', 'Preta, tamanho G', 89.90, 200, 4),
('Tênis Corrida', 'Amortecimento alta performance', 599.99, 40, 4),
('Bola Futebol', 'Tamanho oficial', 120.00, 60, 5),
('Tapete Yoga', 'Antiderrapante e ecológico', 75.00, 85, 5);

select * from produto limit 100;
select * from categoria;


-- UPDATE nome_da_tabela
-- SET
-- coluna1= valor1,
-- coluna2= valor2
-- WHERE condição;


UPDATE produto
SET categoria_id = 3
WHERE id = 3;

SELECT * FROM produto;

UPDATE produto
SET categoria_id=1
WHERE nome LIKE'S%';

UPDATE produto
SET categoria_id=3
WHERE preco>=500;

UPDATE produto
SET estoque = estoque + 30
WHERE id = 1;

UPDATE produto
SET
    nome = 'pc usado - notebook',
    descricao='Notebook com SSD e 16GB de RAM',
    estoque=15,
    categoria_id = 1
WHERE id=4;

DELETE FROM produto WHERE id = 1;

SELECT * FROM produto;

INSERT INTO produto()
VALUE(default, 'telefoneX', 'telefone legal',50.00,200,1)

delete from produto
where nome = 'telefoneX' and id = 12;

delete from produto
where nome = 'telefoneX' or id = 12;