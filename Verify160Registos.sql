SELECT 'Fornecedor' AS Tabela, COUNT(*) AS Total
FROM Fornecedor

UNION ALL

SELECT 'Produto', COUNT(*)
FROM Produto

UNION ALL

SELECT 'Pedido', COUNT(*)
FROM Pedido

UNION ALL

SELECT 'LinhaPedido', COUNT(*)
FROM LinhaPedido

UNION ALL

SELECT 'Rececao', COUNT(*)
FROM Rececao

UNION ALL

SELECT 'Avaliacao', COUNT(*)
FROM Avaliacao;