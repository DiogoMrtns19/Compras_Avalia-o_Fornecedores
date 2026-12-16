SELECT
    F.nome AS Fornecedor,
    COUNT(P.idPedido) AS NumeroPedidos
FROM Fornecedor F
LEFT JOIN Pedido P
    ON F.idFornecedor = P.idFornecedor
GROUP BY F.idFornecedor, F.nome
ORDER BY NumeroPedidos DESC;
GO