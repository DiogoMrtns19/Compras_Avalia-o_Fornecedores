SELECT
    F.nome AS Fornecedor,
    P.idPedido,
    P.dataPrevistaEntrega,
    R.dataRececao,
    DATEDIFF(
        DAY,
        P.dataPrevistaEntrega,
        R.dataRececao
    ) AS DiasAtraso
FROM Fornecedor F
INNER JOIN Pedido P
    ON F.idFornecedor = P.idFornecedor
INNER JOIN Rececao R
    ON P.idPedido = R.idPedido
WHERE R.dataRececao > P.dataPrevistaEntrega
ORDER BY DiasAtraso DESC;
GO