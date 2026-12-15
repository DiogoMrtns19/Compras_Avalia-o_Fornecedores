SELECT
    F.nome AS Fornecedor,
    SUM(P.valorTotal) AS TotalCompras
FROM Fornecedor F
INNER JOIN Pedido P
    ON F.idFornecedor = P.idFornecedor
GROUP BY F.nome
ORDER BY TotalCompras DESC;
GO