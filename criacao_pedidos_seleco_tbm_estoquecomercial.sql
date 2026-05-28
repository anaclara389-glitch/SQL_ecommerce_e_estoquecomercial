-- Active: 1779904746551@@mysql-1c959a5e-estudante-af5b.h.aivencloud.com@18971@ecommerce
USE estoquecomercial;

CREATE TABLE Pedidos (
idPedido INT AUTO_INCREMENT,
idItem INT,
quantidadeComprada INT,
valorTotal  DECIMAL(9,2),
dataPedido DATE,
PRIMARY KEY(idPedido)
);

INSERT INTO Pedidos
(idItem, quantidadeComprada, valorTotal, dataPedido)
VALUES
(2,12,5.20,'2023-11-10'),
(2,20,5.20,'2023-06-15'),
(1,5,7.50,'2023-08-01');

select * from Pedidos;

select * from Itens_Estoque -- igual
where precoVendaItem = (
    select max(precoVendaItem)
    from Itens_Estoque
);

select * from Itens_Estoque 
where precoVendaItem = (
    select precoVendaItem 
    from Itens_Estoque
    where precoVendaItem = 7.50
);

select * from Itens_Estoque -- diferente
where precoVendaItem <> (
    select max(precoVendaItem)
    from Itens_Estoque
);

select * from Itens_Estoque 
where setorItem = (
    select setorItem
    from Itens_Estoque
    where setorItem in ('bebidas')
);

SELECT descricaoItem
FROM Itens_Estoque
WHERE idItem IN (
SELECT idItem
FROM Itens_Estoque
where idItem >= 2
);


SELECT I.descricaoItem,
(
SELECT SUM(P.quantidadeComprada * P.valorTotal)
FROM Pedidos AS P
WHERE P.idItem= I.idItem
)
AS Total_Comprado
FROM Itens_Estoque AS I;

SELECT SUM(quantidadeComprada * valorTotal)
FROM Pedidos;

