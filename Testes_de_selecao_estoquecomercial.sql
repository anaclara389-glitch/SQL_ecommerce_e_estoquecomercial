-- Active: 1778697418307@@mysql-1c959a5e-estudante-af5b.h.aivencloud.com@18971@estoquecomercial
SELECT setorItem from Itens_Estoque
where descricaoItem = 'Iogurte Natural';


SELECT descricaoItem, precoVendaItem
FROM Itens_Estoque
WHERE descricaoItem='Iogurte Natural';

SELECT descricaoItem, setorItem, precoVendaItem
FROM Itens_Estoque
WHERE descricaoItem <>'Iogurte Natural';

select precoVendaItem, estoqueItem
from Itens_Estoque
where descricaoItem = 'Biscoito Integral' and setorItem is null;

select precoVendaItem, estoqueItem
from Itens_Estoque
where descricaoItem is not null;

select descricaoItem, setorItem
from Itens_Estoque 
where idItem = 1 or precoVendaItem > 30;


select descricaoItem 
from Itens_Estoque 
where not precoVendaItem = 7.50;

SELECT descricaoItem
FROM Itens_Estoque
WHERE precoVendaitem between 1.00 and 7.50;

SELECT*FROM Itens_Estoque
WHERE setorItem IN ('Limpeza','Bebidas','Laticínios');

select precoVendaItem
from Itens_Estoque
where setorItem in ('alimentos', 'limpeza', 'praia', 'bebidas', 'laticínios')
order by precoVendaItem desc;


SELECT*FROM Itens_Estoque
WHERE descricaoItem LIKE'%Tom%';

SELECT*FROM Itens_Estoque
WHERE descricaoItem LIKE'%ão%';

SELECT (precoVendaItem * estoqueItem)AS Total_Estoque
FROM Itens_Estoque;

SELECT (precoVendaItem / estoqueItem)AS Resultado_Divisao
FROM Itens_Estoque;

SELECT (precoVendaItem - estoqueItem)AS total
FROM Itens_Estoque;

SELECT (precoVendaItem + estoqueItem)AS total
FROM Itens_Estoque;

SELECT (precoVendaItem * 1.15)AS total
FROM Itens_Estoque;

SELECT (precoVendaItem * @minha_idade)AS total
FROM Itens_Estoque;

set @minha_idade = 25;
set @nome_produto = 'pc';

select precoVendaItem, setorItem
from Itens_Estoque
where setorItem in ('alimentos', 'limpeza', 'praia', 'bebidas', 'laticínios')
order by precoVendaItem, setorItem desc;

SELECT COUNT(descricaoItem) -- contar os elementos
FROM Itens_Estoque
WHERE descricaoItem LIKE'%Molho%';

SELECT AVG(precoVendaItem) -- média
FROM Itens_Estoque;

SELECT SUM(estoqueItem) -- soma
FROM Itens_Estoque;

SELECT MIN(precoVendaItem) -- subtração
FROM Itens_Estoque;

SELECT Max(precoVendaItem) -- subtração
FROM Itens_Estoque;

SELECT SUM(precoVendaItem* estoqueItem)AS Valor_Total_Estoque
FROM Itens_Estoque;

-- 1) verificar quantidade de itens por setor;
-- 2) verificar média de valor do produto por setor;
-- 3) verificar valor min e max por setor;

SELECT setorItem, count(*) as quantidade -- 1 
from Itens_Estoque
group by setorItem;

-- 1) verificar quantida de itens por setor;
SELECT setorItem, count(setorItem) as qtd
from Itens_Estoque
group by setorItem ;
-- 2) verificar média valor produto por setor;
SELECT setorItem, AVG(precoVendaItem) AS MD
FROM Itens_Estoque
group by setorItem;
-- 3) verificar valor min e max por setor;
select setorItem, min(estoqueItem) as min, 
max(precoVendaItem) as max
from Itens_Estoque
group by setorItem;

