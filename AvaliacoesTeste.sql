USE ComprasFornecedores;
GO

-- Inserir 20 avaliacoes dos fornecedores

INSERT INTO Avaliacao
(idFornecedor, idPedido, qualidadeEntrega, prazoEntrega, comentarios)

SELECT
    P.idFornecedor,
    P.idPedido,
    Q.qualidadeEntrega,

    CASE
        WHEN R.dataRececao <= P.dataPrevistaEntrega THEN 100
        WHEN DATEDIFF(DAY, P.dataPrevistaEntrega, R.dataRececao)
             BETWEEN 1 AND 3 THEN 80
        WHEN DATEDIFF(DAY, P.dataPrevistaEntrega, R.dataRececao)
             BETWEEN 4 AND 7 THEN 60
        ELSE 30
    END AS prazoEntrega,

    CASE
        WHEN R.dataRececao <= P.dataPrevistaEntrega
            THEN 'Entrega dentro do prazo'
        ELSE 'Entrega realizada com atraso'
    END AS comentarios

FROM Pedido P

INNER JOIN Rececao R
    ON P.idPedido = R.idPedido

INNER JOIN (
    VALUES
    (1,95),
    (2,88),
    (3,92),
    (4,75),
    (5,98),
    (6,82),
    (7,94),
    (8,85),
    (9,96),
    (10,78),
    (11,93),
    (12,80),
    (13,97),
    (14,76),
    (15,91),
    (16,84),
    (17,95),
    (18,79),
    (19,98),
    (20,83)
) AS Q(idPedido, qualidadeEntrega)
    ON P.idPedido = Q.idPedido

WHERE P.idPedido BETWEEN 1 AND 20;
GO