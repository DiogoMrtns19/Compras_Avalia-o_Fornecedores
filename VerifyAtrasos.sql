SELECT
    R.idPedido,
    P.dataPrevistaEntrega,
    R.dataRececao,

    CASE
        WHEN R.dataRececao > P.dataPrevistaEntrega
        THEN DATEDIFF(
            DAY,
            P.dataPrevistaEntrega,
            R.dataRececao
        )
        ELSE 0
    END AS DiasAtraso

FROM Rececao R

INNER JOIN Pedido P
    ON R.idPedido = P.idPedido

ORDER BY R.idPedido;