-- Active: 1778697418307@@mysql-1c959a5e-estudante-af5b.h.aivencloud.com@18971@estoquecomercial
CREATE DATABASE estoquecomercial;

use estoquecomercial;

CREATE TABLE Itens_Estoque(
    idItem INT NOT NULL AUTO_INCREMENT,
    descricaoItem VARCHAR(200),
    setorItem VARCHAR(200),
    precoVendaItem DOUBLE(9, 2),
    estoqueItem INT,
    PRIMARY KEY (idItem)
);

INSERT INTO Itens_Estoque
(descricaoItem,setorItem,precoVendaItem,estoqueItem)VALUES
('Suco de Laranja','Bebidas','7.50',250),
('Macarrão 1kg','Alimentos','5.20',180),
('Sabão em pó','Limpeza','12.90',90),
('Café Torrado','Alimentos','15.80',120),
('Iogurte Natural','Laticínios','4.30',350),
('Biscoito Integral','Alimentos','3.90',210),
('Molho de Tomate','Alimentos','2.80',500);

select * from Itens_Estoque;

