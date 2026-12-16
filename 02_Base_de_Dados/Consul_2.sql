SELECT
    P.idPedido,
    P.dataPedido,
    F.nome AS Fornecedor,
    P.estado,
    P.valorTotal
FROM Pedido P
INNER JOIN Fornecedor F
    ON P.idFornecedor = F.idFornecedor
ORDER BY P.dataPedido;
GO