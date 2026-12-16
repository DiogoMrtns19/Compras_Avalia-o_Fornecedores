SELECT
    F.nome AS Fornecedor,
    P.idPedido,
    P.dataPedido,
    P.valorTotal
FROM Fornecedor F
INNER JOIN Pedido P
    ON F.idFornecedor = P.idFornecedor
ORDER BY F.nome, P.dataPedido;
GO