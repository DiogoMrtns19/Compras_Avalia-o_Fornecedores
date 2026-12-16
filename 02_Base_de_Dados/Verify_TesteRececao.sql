SELECT
    R.idRececao,
    R.idPedido,
    P.dataPrevistaEntrega,
    R.dataRececao,
    R.quantidadeRecebida,
    R.observacoes
FROM Rececao R
INNER JOIN Pedido P
    ON R.idPedido = P.idPedido
ORDER BY R.idRececao;