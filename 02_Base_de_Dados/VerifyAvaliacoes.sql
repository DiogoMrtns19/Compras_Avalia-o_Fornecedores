SELECT
    A.idAvaliacao,
    F.nome AS Fornecedor,
    A.idPedido,
    A.qualidadeEntrega,
    A.prazoEntrega,
    A.pontuacaoFinal,
    A.comentarios

FROM Avaliacao A

INNER JOIN Fornecedor F
    ON A.idFornecedor = F.idFornecedor

ORDER BY A.pontuacaoFinal DESC;